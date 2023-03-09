From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Thu, 09 Mar 2023 22:59:39 +0000
Message-ID: <219567.c1462941154@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1462941154
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, will try to outline a few things:

My script relies on the `programs.sqlite` file, which is provided by channels, which is why `-I nixpkgs=channel:nixos-unstable` is needed.

It's the same database that helper scripts like `command-not-found` use and https://github.com/NixOS/nixos-search recently added "Programs provided" feature.
This database stores every symlink and executable in `/bin/*` of each evaluated package.

My
```nix
mainProgram = x: x.meta.mainProgram or (lib.getName x);
```
function mimics the `lib.getExe` you linked to, just without the `/nix/store/*/bin/` prefix.

I kinda just expected `nix run` to use `lib.getExe` under the hood, but turns out it doesn't[^1] :eyes: 
[^1]: https://github.com/NixOS/nix/blob/523913d091a0c090edb81d68240695b8f50f5b98/src/nix/app.cc#L89-L111

Assuming I didn't misunderstand the c++ and nix code, it still follows the same `meta.mainProgram or pname or name` logic as `lib.getExe`[^2][^3]

[^2]: https://github.com/NixOS/nixpkgs/blob/1c0eebb1d64f4e07d4bea458b3824b959beb12d4/lib/meta.nix#L146-L148
[^3]: https://github.com/NixOS/nixpkgs/blob/1c0eebb1d64f4e07d4bea458b3824b959beb12d4/lib/strings.nix#L638-L643

My script does not differentiate if `meta.mainProgram` or `pname` or `name` is set.
It just loops through each package and checks if whatever my trimmed down version of `lib.getExe` (`mainProgram`) exists.
It could very well be that some packages have `meta.mainProgram` set, that are wrong or outdated.

---

Take for example `ansible`:

```json
{
  "names": "[\"ansible-vault\",\"ansible-test\",\"ansible-pull\",\"ansible-playbook\",\"ansible-inventory\",\"ansible-galaxy\",\"ansible-doc\",\"ansible-console\",\"ansible-connection\",\"ansible-config\",\"ansible\"]",
  "package": "ansible",
  "system": "x86_64-linux"
},
{
  "names": "[\"ansible-vault\",\"ansible-test\",\"ansible-pull\",\"ansible-playbook\",\"ansible-inventory\",\"ansible-galaxy\",\"ansible-doc\",\"ansible-console\",\"ansible-connection\",\"ansible-config\",\"ansible\"]",
  "package": "ansible_2_12",
  "system": "x86_64-linux"
},
{
  "names": "[\"ansible-vault\",\"ansible-test\",\"ansible-pull\",\"ansible-playbook\",\"ansible-inventory\",\"ansible-galaxy\",\"ansible-doc\",\"ansible-console\",\"ansible-connection\",\"ansible-config\",\"ansible\"]",
  "package": "ansible_2_13",
  "system": "x86_64-linux"
}
```

My script lists 3 `ansible` variants.
`ansible` is an alias to whatever the current `ansible_*` version is, which in turn points to `python3Packages.ansible-core`[^4].

[^4]: https://github.com/NixOS/nixpkgs/blob/1c0eebb1d64f4e07d4bea458b3824b959beb12d4/pkgs/top-level/all-packages.nix#L17172-L17188

`ansible` (not `ansible_2_12` or `ansible_2_13`) would suggest a match of the `ansible` binary in `names[]` (because attribute name [not `drv.name`] == binary name).

`mainProgram pkgs.ansible`, however, yields `ansible-core`, because the aliased `pname` is called `ansible-core`.

 `lib.getExe pkgs.ansible` yields the same result, e.g. `/nix/store/7fnn5sh81kjc2va4xhl175cv929hqyh1-python3.10-ansible-core-2.14.2/bin/ansible-core`.

There are also a lot of `lispPackages.*` my script returns.
E.g. `lispPackages._1am` -> `_1am-lisp-launcher.sh`.
I am not familiar with lisp, but it seems like this comes from
https://github.com/NixOS/nixpkgs/blob/1c0eebb1d64f4e07d4bea458b3824b959beb12d4/pkgs/development/lisp-modules/define-package.nix#L101

Which seems like a very easy fix to add `mainProgram` to https://github.com/NixOS/nixpkgs/blob/1c0eebb1d64f4e07d4bea458b3824b959beb12d4/pkgs/development/lisp-modules/define-package.nix#L114-L116 

```
❯ jq 'map(select(.package | startswith("lispPackages."))) | length' result
388
```

---

I am afraid this response made everything more confusing :sweat_smile: 

But I do strongly agree that some sort of check should be added to borg, nixpkgs-review or whatever. Something that fits in the current workflow, raises awareness.

 




> do you see any chance to automate it? we would at least need to know the actual binary name. then adding it to meta might be possible

Some automated way would be awesome, yeah. No idea how to catch all those weird edge cases, though (yet?)

But there are also A LOT of packages that just have a single binary in their `/bin/*`, which would be trivial to fix:
```
❯ jq 'map(select((.names | fromjson  | length) == 1)) | length' result
2473
```
