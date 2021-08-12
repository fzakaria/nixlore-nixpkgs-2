From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] pkgs/vmware-horizon-client: include version in store path
Date: Thu, 12 Aug 2021 06:40:24 +0000
Message-ID: <133591.patch.39ff1243b590@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/39ff1243b59013be7c4e1865b8461aee30f8ed66
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/vmware-horizon-client/default.nix      | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index 7c6e46c13792..d4324ed9c58e 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -81,7 +81,7 @@ let
   };
 
   vmwareFHSUserEnv = buildFHSUserEnv {
-    name = "vmware-view";
+    name = "vmware-view-${version}";
 
     runScript = "${vmwareHorizonClientFiles}/bin/vmware-view_wrapper";
 
@@ -131,7 +131,8 @@ let
 
 in
 stdenv.mkDerivation {
-  name = "vmware-view";
+  pname = "vmware-view";
+  inherit version;
 
   dontUnpack = true;
 
