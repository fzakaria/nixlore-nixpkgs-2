From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Tell the derivation that it doesn't support linux
Date: Fri, 24 Mar 2023 21:26:20 +0000
Message-ID: <222953.patch.4ff26fd549ed@nixpkgs.nixlore.dev>
In-Reply-To: <222953@nixpkgs.nixlore.dev>
References: <222953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222953/commits/4ff26fd549ed67826ab6174517880be7035233c9
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmpreaper/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index 0bcb7766d3c6..d6fb7d836f57 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -8,6 +8,12 @@ stdenv.mkDerivation rec {
   pname = "tmpreaper";
   version = "1.6.17";
 
+  preConfigure = ''
+    if ! stdenv.isDarwin then
+      throw "Error: tmpreaper is not supported on non-Darwin platforms"
+    fi
+  '';
+
   buildInputs = [ autoconf automake ];
 
   installPhase = ''
