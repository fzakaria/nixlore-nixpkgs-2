From: "NoraCodes" <NoraCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaged Kate doesn't include Nix syntax highlighting
Date: Wed, 23 Feb 2022 15:05:09 +0000
Message-ID: <161537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161537
X-GitHub-Login: NoraCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While KDE's Kate text editor does support syntax highlighting for the Nix language, the version of Kate available in NixOS associates `.nix` files with Bash.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Kate
2. Open a `.nix` Nix language file
3. Observe incorrect syntax highlighting and, if the LSP client is enabled, an error about a failure to launch the Bash language server.

### Expected behavior
Kate installed through NixOS should probably work out of the box with the Nix language. 

### Additional context
The syntax file for Nix is here: https://kate-editor.org/syntax/data/syntax/nix.xml

### Notify maintainers
@ttuegel 

### Metadata

```console
[nora@calembel:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.96, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336103.40ef692a55b"`
 - channels(nora): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161537
