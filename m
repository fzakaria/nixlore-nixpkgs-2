From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proj: disable problematic tests on darwin
Date: Tue, 09 Nov 2021 00:08:59 +0000
Message-ID: <145147.patch.b29b776ea582@nixpkgs.nixlore.dev>
In-Reply-To: <145147@nixpkgs.nixlore.dev>
References: <145147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145147/commits/b29b776ea5826b81f3b4a08c45a85feeaaa3171b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/proj/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index caa270bcf60f..2d46e66af2ee 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
   ];
 
   doCheck = true;
+  # these tests fail on darwin hydra but nowhere else
+  preCheck = lib.optionalString stdenv.isDarwin ''
+    export GTEST_FILTER="-CApi.open_plenty_of_contexts:GridTest.VerticalShiftGridSet_gtx"
+  '';
 
   meta = with lib; {
     description = "Cartographic Projections Library";
