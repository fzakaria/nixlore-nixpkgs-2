From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkexec` always fails (exit code 127)
Date: Mon, 07 Jun 2021 00:25:10 +0000
Message-ID: <126026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126026
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running `pkexec`, it fails to get shell info from `/etc/shells`, making it fail with exit code 127. This affects a program i am currently packaging, as it uses this at runtime.

```
~ > pkexec bin
The value for the SHELL variable was not found the /etc/shells file

This incident has been reported.
```

Apologies if there is an solution for this already, I've never used this before.


**To Reproduce**
Steps to reproduce the behavior:
1. `nix run nixpkgs.polkit -c pkexec any-binary`

**Expected behavior**
The supplied binary gets executed as root, unless otherwise specified.

**Notify maintainers**
@jtojnar 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 21.05pre291486.900115a4f7f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(ivv): `"home-manager, nixpkgs-21.11pre294126.d8eb97e3801"`
 - channels(root): `"nixos-21.11pre293730.1ca6b0a0cc3"`
 - nixpkgs: `/home/ivv/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126026
