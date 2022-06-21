From: "Michael Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: add zfs to PATH when enabled
Date: Tue, 21 Jun 2022 20:41:00 +0000
Message-ID: <178485.patch.c664e9c62cec@nixpkgs.nixlore.dev>
In-Reply-To: <178485@nixpkgs.nixlore.dev>
References: <178485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178485/commits/c664e9c62cece4e0d44ada052cf6a2729748569c
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvirtd requires zpool to access zfs type pools.
---
 pkgs/development/libraries/libvirt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 60f6888d11f1..8b1613c844f6 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -97,6 +97,8 @@ let
   ] ++ optionals enableIscsi [
     libiscsi
     openiscsi
+  ] ++ optionals enableZfs [
+    zfs
   ]);
 in
 
