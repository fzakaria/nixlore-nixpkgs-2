From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shallot: Segmentation fault
Date: Sat, 01 Oct 2022 12:27:54 +0000
Message-ID: <193900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193900
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
shallot throws segfault

### Steps To Reproduce

```console
$ nix-shell -p shallot

$ shallot somepattern
Segmentation fault (core dumped)
```

### Expected behavior
shallot should generate onion hostnames

### Workaround

https://github.com/search?q=vanity+onion

https://github.com/cathugger/mkp224o

https://github.com/rdkr/oniongen-go (not in nixpkgs)

eschalot 1.2.0 is outdated (produces the old V2 onion address format)

### Additional context

#28715
#175248

### Notify maintainers

no maintainers

`pkgs/tools/misc/shallot/default.nix`

```nix

  meta = {
    description = "Allows you to create customized .onion addresses for your hidden service";

    license = lib.licenses.mit;
    homepage = "https://github.com/katmagic/Shallot";
    platforms = lib.platforms.linux;
  };
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.05 (Quokka), 22.05.20220915.178fea1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `""`
 - channels(root): `"nixpkgs-unstable-e9545762b032559c27d8ec9141ed63ceca1aa1ac"`
 - nixpkgs: `/nix/store/k6h78frhk0w6ll4w7dfdh7fa5y0kdxkq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193900
