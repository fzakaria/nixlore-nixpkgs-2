From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Wed, 28 Sep 2022 08:40:29 +0000
Message-ID: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since 6762de9a28e248f46bd0810e03c9666289de8e1d from #191171, evaluating my configuration of nixos-unstable is giving:

```
error: infinite recursion encountered

       at /home/aengelen/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:470:19:

          469|       inherit (validity) unfree broken unsupported insecure;
          470|       available = validity.valid != "no"
             |                   ^
          471|                && (if config.checkMetaRecursively or false
(use '--show-trace' to show detailed location information)
```

I'm still encountering it at the latest nixos-unstable, 7e52b35fe98481a279d89f9c145f8076d049d2b9

### Steps To Reproduce

I have not further narrowed down whether it is something specific to my configuration that triggers the issue, but here is the snippet from my configuration.nix that might be most relevant:

```
  nixpkgs.config.allowUnfree = false;
  nixpkgs.config.checkMetaRecursively = true;
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.g
etName pkg) [
    "zoom"
    # needed by zoom
    "faac"
    # printing
    "hplip"
    "canon-cups-ufr2"
  ];
```

Disabling `nixpkgs.config.checkMetaRecursively` makes the problem go away, but I kinda don't want to ;).

### Notify maintainers

@piegamesde @fricklerhandwerk 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.9, NixOS, 22.11 (Raccoon), 22.11.git.254a6aada9a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193296
