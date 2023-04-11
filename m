From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmake: fix version information and date of the man page, refactor
Date: Tue, 11 Apr 2023 16:22:53 +0000
Message-ID: <225768.patch.76010e75e6f8@nixpkgs.nixlore.dev>
In-Reply-To: <225768@nixpkgs.nixlore.dev>
References: <225768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225768/commits/76010e75e6f81d0e09aceb675b842514e211cbf1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/checkmake/default.nix | 55 ++++++++++++--------
 1 file changed, 33 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/checkmake/default.nix b/pkgs/development/tools/checkmake/default.nix
index 25da89281d77..f25a825e37d9 100644
--- a/pkgs/development/tools/checkmake/default.nix
+++ b/pkgs/development/tools/checkmake/default.nix
@@ -1,4 +1,10 @@
-{ buildGoModule, fetchFromGitHub, pandoc, lib }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, pandoc
+, go
+}:
 
 buildGoModule rec {
   pname = "checkmake";
@@ -8,37 +14,42 @@ buildGoModule rec {
     owner = "mrtazz";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Ql8XSQA/w7wT9GbmYOM2vG15GVqj9LxOGIu8Wqp9Wao=";
+    hash = "sha256-Ql8XSQA/w7wT9GbmYOM2vG15GVqj9LxOGIu8Wqp9Wao=";
   };
 
-  vendorSha256 = null;
-
-  nativeBuildInputs = [ pandoc ];
-
-  preBuild =
-    let
-      buildVars = {
-        version = version;
-        buildTime = "N/A";
-        builder = "nix";
-        goversion = "$(go version | egrep -o 'go[0-9]+[.][^ ]*')";
-      };
-      buildVarsFlags = lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "-X main.${k}=${v}") buildVars);
-    in
-    ''
-      buildFlagsArray+=("-ldflags=${buildVarsFlags}")
-    '';
+  vendorHash = null;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pandoc
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.buildTime=1970-01-01T00:00:00Z"
+    "-X=main.builder=nixpkgs"
+    "-X=main.goversion=go${go.version}"
+  ];
+
+  postPatch = ''
+    substituteInPlace man/man1/checkmake.1.md \
+      --replace REPLACE_DATE 1970-01-01T00:00:00Z
+  '';
 
-  ldflags = [ "-s" "-w" ];
+  postBuild = ''
+    pandoc man/man1/checkmake.1.md -st man -o man/man1/checkmake.1
+  '';
 
   postInstall = ''
-    mkdir -p $out/share/man/man1
-    pandoc -s -t man -o $out/share/man/man1/checkmake.1 man/man1/checkmake.1.md
+    installManPage man/man1/checkmake.1
   '';
 
   meta = with lib; {
     description = "Experimental tool for linting and checking Makefiles";
     homepage = "https://github.com/mrtazz/checkmake";
+    changelog = "https://github.com/mrtazz/checkmake/releases/tag/${src.rev}";
     license = licenses.mit;
     maintainers = with maintainers; [ vidbina ];
     longDescription = ''
