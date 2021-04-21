From: "gfrascadorio" <gfrascadorio@sharklasers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker: fix systemd unit files
Date: Wed, 21 Apr 2021 02:32:21 +0000
Message-ID: <120019.patch.d625928009f5@nixpkgs.nixlore.dev>
In-Reply-To: <120019@nixpkgs.nixlore.dev>
References: <120019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120019/commits/d625928009f5b9d5b6c4557221d922d66aefabe1
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing docker.socket file and patch ExecStart in docker.service
so these units are useful on non-nixos systems using systemd.
(issue #70407)
---
 pkgs/applications/virtualization/docker/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index f3d5572750fe..e93115beb78f 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -105,6 +105,8 @@ rec {
 
         # systemd
         install -Dm644 ./contrib/init/systemd/docker.service $out/etc/systemd/system/docker.service
+        substituteInPlace $out/etc/systemd/system/docker.service --replace /usr/bin/dockerd $out/bin/dockerd
+        install -Dm644 ./contrib/init/systemd/docker.socket $out/etc/systemd/system/docker.socket
       '';
 
       DOCKER_BUILDTAGS = []
@@ -195,6 +197,11 @@ rec {
       ./man/md2man-all.sh -q
 
       installManPage man/*/*.[1-9]
+    '' + ''
+      # systemd
+      mkdir -p $out/etc/systemd/system
+      ln -s ${moby}/etc/systemd/system/docker.service $out/etc/systemd/system/docker.service
+      ln -s ${moby}/etc/systemd/system/docker.socket $out/etc/systemd/system/docker.socket
     '';
 
     passthru.tests = { inherit (nixosTests) docker; };
