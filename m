From: "marble" <git@computer-in.love>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: fix cross compilation
Date: Fri, 08 Sep 2023 12:11:17 +0000
Message-ID: <254017.patch.a4f6862fb17a@nixpkgs.nixlore.dev>
In-Reply-To: <254017@nixpkgs.nixlore.dev>
References: <254017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254017/commits/a4f6862fb17a1a325090a309b362cddba7292a61
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 03b3504c68e8..a9703045cd70 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
       substituteInPlace $file \
         --replace '/usr/bin/env python2' '/usr/bin/env python'
     done
+
+    # needed for cross compilation
+    substituteInPlace ./chelper/__init__.py \
+      --replace 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
   '';
 
   # NB: We don't move the main entry point into `/bin`, or even symlink it,
