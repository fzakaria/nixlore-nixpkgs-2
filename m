From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quarto does not work with vscode visual editor mode
Date: Tue, 19 Sep 2023 10:10:50 +0000
Message-ID: <256074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256074
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

when updating quarto to most recent version of unstable `1.3.450` and trying to start visual editor in vscode (part of the quarto extension), it is looking for `pandoc` under its own bin/tools and cannot find it (it is not there)
```
Request pandoc_list_extensions failed with message: spawn /nix/store/njcf9198frvc823w1jrq71lniqycfqsi-quarto-1.3.450/bin/tools/pandoc ENOENT
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install vscode and quarto (at least quarto from unstable)
2. install vscode quarto extension
3. create .qmd file and try starting visual editor mode

### Expected behavior
The visual editor mode should start

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/4255480/144cb83c-791a-4a77-8b89-f53d4f8e36a0)

### Notify maintainers

@minijackson
@MrTarantoga

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.05 (Stoat), 23.05.3580.5d017a8822e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(ssahm): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256074
