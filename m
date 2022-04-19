From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] premake5: mark broken on darwin aarch64
Date: Tue, 19 Apr 2022 13:08:36 +0000
Message-ID: <169328.patch.5520524efdfb@nixpkgs.nixlore.dev>
In-Reply-To: <169328@nixpkgs.nixlore.dev>
References: <169328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169328/commits/5520524efdfbabdba5e1a066446f1922205a8c8f
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/premake/5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
index 869fe21ed783..3c7dc14327ea 100644
--- a/pkgs/development/tools/misc/premake/5.nix
+++ b/pkgs/development/tools/misc/premake/5.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
     description = "A simple build configuration and project generation tool using lua";
     license = lib.licenses.bsd3;
     platforms = platforms.darwin ++ platforms.linux;
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }
