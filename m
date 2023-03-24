From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Include apple silicon and intel version of darwin
Date: Fri, 24 Mar 2023 21:26:22 +0000
Message-ID: <222953.patch.ed50c3a90447@nixpkgs.nixlore.dev>
In-Reply-To: <222953@nixpkgs.nixlore.dev>
References: <222953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222953/commits/ed50c3a90447cf9348c44d925d0f409519ee1892
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmpreaper/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index 8b151b4b4651..e9ad48411350 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -23,8 +23,12 @@ stdenv.mkDerivation rec {
     url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.tar.gz";
     sha256 = sha256-default;
   };
-  homepage = "https://packages.debian.org/sid/tmpreaper";
-  description = "Clean up files in directories based on their age";
-  license = "GPL-2.0-only";
-  platforms = platforms.darwin;
+
+  meta = {
+    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+    homepage = "https://packages.debian.org/sid/tmpreaper";
+    description = "Clean up files in directories based on their age";
+    license = "GPL-2.0-only";
+  };
+
 }
