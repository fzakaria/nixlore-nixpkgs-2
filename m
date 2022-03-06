From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onlykey-agent: 1.1.11 -> 1.1.12
Date: Sun, 06 Mar 2022 19:04:41 +0000
Message-ID: <163048.patch.838c2c7a908e@nixpkgs.nixlore.dev>
In-Reply-To: <163048@nixpkgs.nixlore.dev>
References: <163048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163048/commits/838c2c7a908e0d629e68c278cf8e79c7a09622ff
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/onlykey-agent/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
index 84c65b913458..c1a4b236d29e 100644
--- a/pkgs/tools/security/onlykey-agent/default.nix
+++ b/pkgs/tools/security/onlykey-agent/default.nix
@@ -6,11 +6,11 @@
 let
   # onlykey requires a patched version of libagent
   lib-agent = with python3Packages; libagent.overridePythonAttrs (oa: rec{
-    version = "1.0.2";
+    version = "1.0.3";
     src = fetchPypi {
       inherit version;
       pname = "lib-agent";
-      sha256 = "sha256-NAimivO3m4UUPM4JgLWGq2FbXOaXdQEL/DqZAcy+kEw=";
+      sha256 = "sha256-hFaT6FQMZNU6xsUxt0nVqJMlz0a0skhgxE1pvuyreR8=";
     };
     propagatedBuildInputs = oa.propagatedBuildInputs or [ ] ++ [
       pynacl
@@ -32,11 +32,11 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "onlykey-agent";
-  version = "1.1.11";
+  version = "1.1.12";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-YH/cqQOVy5s6dTp2JwxM3s4xRTXgwhOr00whtHAwZZI=";
+    sha256 = "sha256-vD+jWC0XmOI+w1Qoi36AhQHJY4xBekuVCDodeC/8BpU=";
   };
 
   propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli ];
