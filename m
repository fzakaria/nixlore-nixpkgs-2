From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.xenstore_transport: minor cleaning
Date: Mon, 19 Dec 2022 09:22:52 +0000
Message-ID: <206827.patch.45c8a267e205@nixpkgs.nixlore.dev>
In-Reply-To: <206827@nixpkgs.nixlore.dev>
References: <206827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206827/commits/45c8a267e20512c657ca63d5231ca46ac8f92b8c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f8292722845190f5f824fe5ae8b1012ddbf481a)
---
 pkgs/development/ocaml-modules/xenstore-tool/default.nix      | 2 +-
 pkgs/development/ocaml-modules/xenstore_transport/default.nix | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/xenstore-tool/default.nix b/pkgs/development/ocaml-modules/xenstore-tool/default.nix
index 34f32e4f117c..4b6c0d89a82a 100644
--- a/pkgs/development/ocaml-modules/xenstore-tool/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore-tool/default.nix
@@ -3,7 +3,7 @@
 buildDunePackage {
   pname = "xenstore-tool";
 
-  inherit (xenstore_transport) src version useDune2 minimumOCamlVersion;
+  inherit (xenstore_transport) src version;
 
   buildInputs = [ xenstore_transport xenstore lwt ];
 
diff --git a/pkgs/development/ocaml-modules/xenstore_transport/default.nix b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
index 1981f2d5cabb..a7fb853f3bec 100644
--- a/pkgs/development/ocaml-modules/xenstore_transport/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
@@ -4,8 +4,7 @@ buildDunePackage rec {
   pname = "xenstore_transport";
   version = "1.3.0";
 
-  minimumOCamlVersion = "4.04";
-  useDune2 = true;
+  minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "xapi-project";
