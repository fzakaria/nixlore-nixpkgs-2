From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ethernet:_3.0.0_=E2=86=92_3.2.0?=
Date: Wed, 23 Aug 2023 19:07:14 +0000
Message-ID: <251022.patch.839e22ee64c5@nixpkgs.nixlore.dev>
In-Reply-To: <251022@nixpkgs.nixlore.dev>
References: <251022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251022/commits/839e22ee64c5becba02dce7359bb136a5fcbab99
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ethernet/default.nix            | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ethernet/default.nix b/pkgs/development/ocaml-modules/ethernet/default.nix
index a27a91d9d8e91..c16534744d06c 100644
--- a/pkgs/development/ocaml-modules/ethernet/default.nix
+++ b/pkgs/development/ocaml-modules/ethernet/default.nix
@@ -6,32 +6,23 @@
 , lwt
 , macaddr
 , mirage-net
-, mirage-profile
-, ppx_cstruct
 }:
 
 buildDunePackage rec {
   pname = "ethernet";
-  version = "3.0.0";
+  version = "3.2.0";
 
   minimalOCamlVersion = "4.08";
 
-  duneVersion = "3";
-
   src = fetchurl {
-    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
-    hash = "sha256:0a898vp9dw42majsvzzvs8pc6x4ns01wlwhwbacixliv6vv78ng9";
+    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    hash = "sha256-TB2nAhQiHZ1Dk6n/3i49s9HKNH92yNUl3xl94hByrAk=";
   };
 
-  buildInputs = [
-    ppx_cstruct
-  ];
-
   propagatedBuildInputs = [
     cstruct
     mirage-net
     macaddr
-    mirage-profile
     lwt
     logs
   ];
