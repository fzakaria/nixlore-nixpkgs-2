From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xquartz and xorg.xorgserver: xquartz package is broken due to missing xorgserver patches
Date: Mon, 24 Apr 2023 22:22:24 +0000
Message-ID: <228042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228042
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `xquartz` package carefully sets the `XQUARTZ_DEFAULT_SERVER`, `XQUARTZ_DEFAULT_CLIENT`, etc. environment variables when invoking `Xquartz` from the `xorg.xorgserver` package, but the patch that actually honors these environment variables was dropped 5 years ago in https://github.com/NixOS/nixpkgs/commit/c839771129f17cad501effb6676b0e0cde5cbd0b

In addition, the package installs a shell script at `XQuartz.app/Contents/MacOS/X11`, but shell scripts are not allowed as bundle executables anymore - upstream now puts that shell script at `XQuartz.app/Contents/MacOS/X11.sh` but the `xquartz` package has never been updated.

This produces a subtly or not-so-subtly (depending on what else is in your Nix store) `XQuartz.app`.

I think at the very least `bundle_main.patch` and `stub.patch` need to be restored. I think some of the other work that the `xquartz` package does is also vestigial now, but I'm not sure what it was trying to initially accomplish.

I'm willing to try putting together a PR to update the `xquartz` package from its bitrot, but I'm afraid I would break something in the process.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `xquartz` and try to launch the built `XQuartz.app`

### Expected behavior
X should run from the `xquartz` package that you just built. Instead, it fails in several different ways:
- `xkbcomp` can't be found
- `quartz-wm` won't be started
- A random `XQuartz.app` from your disk (from e.g. a previous package in the nix store) is launched instead of the one you double-clicked on.
- The system thinks that `bash` is trying to access the disk, instead of `XQuartz.app`, and you have random permission problems.

### Notify maintainers

@cstrahan @matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS `
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228042
