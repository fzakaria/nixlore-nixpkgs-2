From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gprojector: change fetchTarball to fetchzip
Date: Thu, 13 Jan 2022 20:13:40 +0000
Message-ID: <154932.patch.f957524ea88e@nixpkgs.nixlore.dev>
In-Reply-To: <154932@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932/commits/f957524ea88e45c1c8bc4109fe88c3eb6dbfaf18
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gprojector/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
index 891f82343ecf..446e4d6d3c1b 100644
--- a/pkgs/applications/science/astronomy/gprojector/default.nix
+++ b/pkgs/applications/science/astronomy/gprojector/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, fetchzip
 , jre
 , makeDesktopItem
 , makeWrapper
@@ -10,9 +11,9 @@ stdenv.mkDerivation rec {
   pname = "gprojector";
   version = "3.0.2";
 
-  src = builtins.fetchTarball {
+  src = fetchzip {
     url = "https://www.giss.nasa.gov/tools/gprojector/download/G.ProjectorJ-${version}.tgz";
-    sha256 = "sha256:01bp1pyhy7jk1s24j7cl2qx8wjn2dcsjf2ahnsbccxvnicwrkw92";
+    sha256 = "sha256-IvGZOYt2d8aWtlAJJzVrwkqOOhaUHUmEDlMeD/0NdwU=";
   };
 
   desktopItem = makeDesktopItem {
