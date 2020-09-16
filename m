From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sslyze: Update dependencies
Date: Wed, 16 Sep 2020 18:19:21 +0000
Message-ID: <98121.patch.b036cd5f45a3@nixpkgs.nixlore.dev>
In-Reply-To: <98121@nixpkgs.nixlore.dev>
References: <98121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98121/commits/b036cd5f45a3fa361e1ea047e543524105edd3a8
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not seem to support cryptography >= 3:
  https://github.com/nabla-c0d3/sslyze/issues/455

  * remove unecessary patch
  * mark as broken

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/development/python-modules/sslyze/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
index c127f6ea2e56..a150c6d958d9 100644
--- a/pkgs/development/python-modules/sslyze/default.nix
+++ b/pkgs/development/python-modules/sslyze/default.nix
@@ -19,11 +19,6 @@ buildPythonPackage rec {
     sha256 = "06mwzxw6xaqin2gwzcqb9r7qhbyx3k7zcxygxywi2bpxyjv9lq32";
   };
 
-  patchPhase = ''
-    substituteInPlace setup.py \
-      --replace "cryptography>=2.6,<=2.9" "cryptography>=2.6,<=3"
-  '';
-
   checkInputs = [ pytest ];
 
   checkPhase = ''
@@ -48,5 +43,6 @@ buildPythonPackage rec {
     platforms = platforms.linux ++ platforms.darwin;
     license = licenses.agpl3;
     maintainers = with maintainers; [ veehaitch ];
+    broken = true; # Needs cryptography <= 2.9, but nixpkgs has cryptography > 3 now
   };
 }
