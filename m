From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evcxr does not pull in rust binary by default, fails interpretation
Date: Mon, 26 Dec 2022 18:53:15 +0000
Message-ID: <207861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207861
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p evcxr --run evcxr
Welcome to evcxr. For help, type :help
>> 1+2
Error: Failed to run rustc: No such file or directory (os error 2)
```

I think `evcxr` should pull in `rustc` into `PATH`. If I for comparison pull in `rustc` it does work:

```
$ nix-shell -p evcxr -p rustc --run evcxr
Welcome to evcxr. For help, type :help
>> 1+2
3
```

Worth adding it?

### Notify maintainers

@Ma27 @protoben 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11, NixOS, 23.05 (Stoat), 23.05pre436728.652e92b8064`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(slyfox): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207861
