From: "Will Young" <lost.networking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] add libobjc
Date: Tue, 10 May 2022 19:45:56 +0000
Message-ID: <172376.patch.cbe78477c15f@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376/commits/cbe78477c15fe41e317e543c8399aeeae945c297
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/91.nix | 5 +++++
 pkgs/top-level/all-packages.nix                   | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
index 98e4dcbeed52..5ab0cb79b45a 100644
--- a/pkgs/development/interpreters/spidermonkey/91.nix
+++ b/pkgs/development/interpreters/spidermonkey/91.nix
@@ -17,6 +17,7 @@
 
 # runtime
 , icu
+, libobjc
 , nspr
 , readline
 , zlib
@@ -48,8 +49,12 @@ stdenv.mkDerivation rec {
   ];
 =======
     m4
+<<<<<<< HEAD
   ] ++ lib.optionals stdenv.isDarwin [ xcbuildHook ];
 >>>>>>> a199edf1da3 (xcbuild needed on darwin)
+=======
+  ] ++ lib.optionals stdenv.isDarwin [ xcbuildHook libobjc ];
+>>>>>>> c29bd5ea4b3 (add libobjc)
 
   buildInputs = [
     icu
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d43c24a7fdad..40181f4f51c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14625,7 +14625,9 @@ with pkgs;
   sparkleshare = callPackage ../applications/version-management/sparkleshare { };
 
   spidermonkey_78 = callPackage ../development/interpreters/spidermonkey/78.nix { };
-  spidermonkey_91 = callPackage ../development/interpreters/spidermonkey/91.nix { };
+  spidermonkey_91 = callPackage ../development/interpreters/spidermonkey/91.nix {
+    inherit (darwin) libobjc;
+  };
 
   ssm-agent = callPackage ../applications/networking/cluster/ssm-agent { };
   ssm-session-manager-plugin = callPackage ../applications/networking/cluster/ssm-session-manager-plugin { };
