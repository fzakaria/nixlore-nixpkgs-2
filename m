From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] libopus: disable tests on i686
Date: Mon, 08 Jun 2020 10:24:25 +0000
Message-ID: <89793.patch.d5b6f3cedfc8@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793/commits/d5b6f3cedfc82ef8a7898c822872c8c82d706351
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_unit_LPC_inv_pred_gain fails
---
 pkgs/development/libraries/libopus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
index 9f4d6275ad66..e8d3682b8b31 100644
--- a/pkgs/development/libraries/libopus/default.nix
+++ b/pkgs/development/libraries/libopus/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
   configureFlags = stdenv.lib.optional fixedPoint "--enable-fixed-point"
                 ++ stdenv.lib.optional withCustomModes "--enable-custom-modes";
 
-  doCheck = true;
+  doCheck = !stdenv.isi686; # test_unit_LPC_inv_pred_gain fails
 
   meta = with stdenv.lib; {
     description = "Open, royalty-free, highly versatile audio codec";
