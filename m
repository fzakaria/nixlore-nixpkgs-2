From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?elvish:_=E2=80=98daemon_is_not_supported_in_this_build=E2=80=99?=
Date: Sat, 01 Jan 2022 05:06:53 +0000
Message-ID: <153034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153034
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Elvish v0.17.0 seems to be built without daemon support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout master branch (caecbc46babb837d8021bcb5e250c83943720474)
2. `nix-build -A elvish`
3.
```
❯ ./result/bin/elvish
daemon is not supported in this build
Exception: ./result/bin/elvish exited with 2
[tty 149], line 1: ./result/bin/elvish
```
This error also occurs for e.g. `./result/bin/elvish -c 'echo test'`, but not when using `-help`, `-buildinfo`, and `-version`.

### Expected behavior
The Elvish interactive shell would start.

### Notify maintainers
@vrthra @AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

As mentioned above I'm using the master branch of nixpkgs (commit caecbc46babb837d8021bcb5e250c83943720474).

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.2.0, macOS 10.16` (I'm actually using macOS 12.1; not sure why `nix-info` gives the wrong result)
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(myusername): `"darwin, home-manager, nixpkgs-22.05pre340506.5c37ad87222"`
 - channels(root): `"darwin, home-manager, nixpkgs-22.05pre340506.5c37ad87222"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153034
