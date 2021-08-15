From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Reverse conditional in meta.broken
Date: Sun, 15 Aug 2021 20:21:12 +0000
Message-ID: <134266.patch.a07505d5181d@nixpkgs.nixlore.dev>
In-Reply-To: <134266@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266/commits/a07505d5181dcde3a6e0a817af16905dc04bc32e
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ply/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
index aa8be5c6611d..a85c3c87cb80 100644
--- a/pkgs/os-specific/linux/ply/default.nix
+++ b/pkgs/os-specific/linux/ply/default.nix
@@ -36,6 +36,6 @@ in stdenv.mkDerivation {
     homepage = "https://wkz.github.io/ply/";
     license = [ licenses.gpl2 ];
     maintainers = with maintainers; [ mic92 mbbx6spp ];
-    broken = lib.versionAtLeast kernel.version "4.0";
+    broken = lib.versionOlder kernel.version "4.0";
   };
 }
