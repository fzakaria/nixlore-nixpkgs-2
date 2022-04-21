From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move dockerd into a separate output of docker
Date: Thu, 21 Apr 2022 01:23:26 +0000
Message-ID: <169505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169505
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`docker` contains symlinks to `dockerd` and `dockerd-rootless` from `moby` which has a very large closure. Please put the `moby`-related symlinks into a separate output so that it's possible to install the CLI without the daemon, eg when creating a container or a shell that will communicate with a daemon that's already running on the host or on another host.

### Steps To Reproduce
Steps to reproduce the behavior:

```shellsession
$ for O in out man; do
>   nix-store -qR $(nix-build --no-out-link -A docker.$O .)  | xargs du -ch | tail -n1 | sed "s/total/$O/"
> done
865M	out
820K	man
```

### Expected behavior
After splitting `dockerd` into a new `daemon` output:

```shellsession
$ for O in out man daemon; do
>   nix-store -qR $(nix-build --no-out-link -A docker.$O .)  | xargs du -ch | tail -n1 | sed "s/total/$O/"
> done
165M	out
820K	man
740M	daemon
```

I used `nixpkgs` commit 0dbbb373ab5 for these tests.

### Additional context
I could submit a PR with the following changes:
```diff
diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index ef9050f47d9..cfb83b2025b 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -190,7 +190,7 @@ rec {
       cd -
     '';
 
-    outputs = ["out" "man"];
+    outputs = ["out" "man" "daemon"];
 
     installPhase = ''
       cd ./go/src/${goPackagePath}
@@ -200,13 +200,14 @@ rec {
         --prefix PATH : "$out/libexec/docker:$extraPath"
     '' + optionalString (!clientOnly) ''
       # symlink docker daemon to docker cli derivation
-      ln -s ${moby}/bin/dockerd $out/bin/dockerd
-      ln -s ${moby}/bin/dockerd-rootless $out/bin/dockerd-rootless
+      mkdir -p $daemon/bin
+      ln -s ${moby}/bin/dockerd $daemon/bin/dockerd
+      ln -s ${moby}/bin/dockerd-rootless $daemon/bin/dockerd-rootless
 
       # systemd
-      mkdir -p $out/etc/systemd/system
-      ln -s ${moby}/etc/systemd/system/docker.service $out/etc/systemd/system/docker.service
-      ln -s ${moby}/etc/systemd/system/docker.socket $out/etc/systemd/system/docker.socket
+      mkdir -p $daemon/etc/systemd/system
+      ln -s ${moby}/etc/systemd/system/docker.service $daemon/etc/systemd/system/docker.service
+      ln -s ${moby}/etc/systemd/system/docker.socket $daemon/etc/systemd/system/docker.socket
     '' + ''
       # completion (cli)
       installShellCompletion --bash ./contrib/completion/bash/docker
```

However, I realize there will need to be NixOS changes as well since it references the daemon.

### Notify maintainers
@offline @tailhook @vdemeester @periklis @mikroskeem @maxeaubrey

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.106, NixOS, 21.11 (Porcupine), 21.11.337100.7b38b03d76a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-21.11.337100.7b38b03d76a"`
 - channels($USER): `"nixpkgs-22.05pre369988.1ffba9f2f68"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169505
