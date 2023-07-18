From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker fails to run containers
Date: Tue, 18 Jul 2023 12:51:04 +0000
Message-ID: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

docker fails to run containers since go has been updated to go1.20.6.

Issue is known upstream: https://github.com/moby/moby/issues/45935 (concise explanation in https://github.com/docker/cli/issues/4437#issuecomment-1637715017)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update from the channel nixos-23.05-small
2. Try a `docker run alpine sh`. Fails with `http: invalid Host header`

### Expected behavior

I can run containers on my server :sob: 

### Quickfix

While I'm waiting for a released fix on nixpkgs, how can I circumvent this? Easiest way seems to downgrade go version used to compile various docker binaries, but docker's https://github.com/nixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/default.nix can't accept overrides as various packages are built in a `let...in`.

Is there an easy way to revert commit e5a213cdcef7cebd8c2e2e07767fc943370dfbb5 in nixpkgs?
Or is there any easy way to fix this?

Thanks y'all!

### Notify maintainers

docker: @offlinehacker @tailhook @vdemeester @periklis @mikroskeem @maxeaubrey 
go: @kalbasit @Mic92 @zowoq @qbit 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.2067.5f621193137`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05-small, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244159
