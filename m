From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] docker: add passthru.tests
Date: Sun, 22 Nov 2020 01:05:15 +0000
Message-ID: <104548.patch.ed5cfc30c9a4@nixpkgs.nixlore.dev>
In-Reply-To: <104548@nixpkgs.nixlore.dev>
References: <104548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104548/commits/ed5cfc30c9a4cb996dd7979dc9faa7271b96e067
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index dad5b43e5b05..d3200bba928c 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -4,6 +4,7 @@
 , sqlite, iproute, lvm2, systemd
 , btrfs-progs, iptables, e2fsprogs, xz, utillinux, xfsprogs, git
 , procps, libseccomp
+, nixosTests
 }:
 
 with lib;
@@ -184,6 +185,8 @@ rec {
       installManPage man/*/*.[1-9]
     '';
 
+    passthru.tests = { inherit (nixosTests) docker; };
+
     meta = {
       homepage = "https://www.docker.com/";
       description = "An open source project to pack, ship and run any application as a lightweight container";
