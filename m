From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] writeShellApplication: set meta.mainProgram
Date: Tue, 12 Oct 2021 19:36:17 +0000
Message-ID: <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400/commits/174995d14f680db4d820ee8daeeb7cd7840b0147
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 090986dda5f8..2966675be7ca 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -292,13 +292,16 @@ rec {
         ${text}
       '';
 
-      checkPhase = if checkPhase == null then ''
-        runHook preCheck
-        ${stdenv.shell} -n $out/bin/${name}
-        ${shellcheck}/bin/shellcheck $out/bin/${name}
-        runHook postCheck
-      ''
-      else checkPhase;
+      checkPhase =
+        if checkPhase == null then ''
+          runHook preCheck
+          ${stdenv.shell} -n $out/bin/${name}
+          ${shellcheck}/bin/shellcheck $out/bin/${name}
+          runHook postCheck
+        ''
+        else checkPhase;
+
+      meta.mainProgram = name;
     };
 
   # Create a C binary
