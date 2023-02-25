From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.directfb: mark broken for Musl
Date: Sat, 25 Feb 2023 15:58:38 +0000
Message-ID: <218276.patch.04bf103b5262@nixpkgs.nixlore.dev>
In-Reply-To: <218276@nixpkgs.nixlore.dev>
References: <218276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218276/commits/04bf103b5262e46270b895c00df1f3e67cb15933
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue: https://github.com/NixOS/nixpkgs/issues/218274
---
 pkgs/development/libraries/directfb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/directfb/default.nix b/pkgs/development/libraries/directfb/default.nix
index 0a06881b5806..0f4e62789a27 100644
--- a/pkgs/development/libraries/directfb/default.nix
+++ b/pkgs/development/libraries/directfb/default.nix
@@ -75,5 +75,7 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21;
     platforms = platforms.linux;
     maintainers = [ maintainers.bjornfor ];
+    broken = stdenv.hostPlatform.isMusl; # Broken at 2022-02-25
+                                         # See https://github.com/NixOS/nixpkgs/issues/218274
   };
 }
