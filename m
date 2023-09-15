From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evil-WinRM OpenSSL: initialization error
Date: Fri, 15 Sep 2023 11:43:11 +0000
Message-ID: <255276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255276
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Evil-WinRM package fails to login to remote windows machine

### Steps To Reproduce
Steps to reproduce the behavior:
1. ` nix-shell -p evil-winrm `
2. `evil-winrm -i IP_WINDOWS_MACHINE -u administrator -p pass`

### Expected behavior
Successful login to Windows machine

### Screenshots
```
$ evil-winrm -i 10.129.19.184 -u administrator -p badminton

Evil-WinRM shell v3.3

Info: Establishing connection to remote endpoint

Error: An error of type OpenSSL::Digest::DigestError happened, message is Digest initialization failed: initialization error

Error: Exiting with code 1
```

### Additional context
Installing via `gem install evil-winrm` produce same error



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.2-zen1, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255276
