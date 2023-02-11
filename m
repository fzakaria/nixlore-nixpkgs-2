From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v8_8_x: mark broken with GCC 12
Date: Sat, 11 Feb 2023 22:09:19 +0000
Message-ID: <215883.patch.806c651068b2@nixpkgs.nixlore.dev>
In-Reply-To: <215883@nixpkgs.nixlore.dev>
References: <215883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215883/commits/806c651068b2a59f068ab9ec53b9aae043ca6104
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0cc248030c03194564132f78350673325593ec36)
---
 pkgs/development/libraries/v8/8_x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/v8/8_x.nix b/pkgs/development/libraries/v8/8_x.nix
index b5184bafcbff..467fc4b5de47 100644
--- a/pkgs/development/libraries/v8/8_x.nix
+++ b/pkgs/development/libraries/v8/8_x.nix
@@ -166,5 +166,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ cstrahan proglodyte matthewbauer ];
     platforms = platforms.unix;
     license = licenses.bsd3;
+    broken = lib.versionAtLeast stdenv.cc.version "12";
   };
 }
