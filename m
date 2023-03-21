From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ex_doc: use mix from pkgsBuildHost to build
Date: Tue, 21 Mar 2023 18:32:38 +0000
Message-ID: <222407.patch.072c8f6fdc6b@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407/commits/072c8f6fdc6b6f805cf428eb34f3c24eafddac12
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/ex_doc/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/beam-modules/ex_doc/default.nix b/pkgs/development/beam-modules/ex_doc/default.nix
index b7dd0afd2da1..35480b028bdf 100644
--- a/pkgs/development/beam-modules/ex_doc/default.nix
+++ b/pkgs/development/beam-modules/ex_doc/default.nix
@@ -5,6 +5,7 @@
   fetchMixDeps,
   mixRelease,
   nix-update-script,
+  pkgsBuildHost,
 
   # for tests
   beam27Packages,
@@ -13,6 +14,7 @@
 # Based on ../elixir-ls/default.nix
 
 let
+  buildElixir = pkgsBuildHost.beam_minimal.packages.erlang.elixir;
   pname = "ex_doc";
   version = "0.40.1";
   src = fetchFromGitHub {
@@ -50,6 +52,18 @@ mixRelease {
     updateScript = nix-update-script { };
   };
 
+  configurePhase = ''
+    runHook preConfigure
+    ${buildElixir}/bin/mix deps.compile --no-deps-check
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    ${buildElixir}/bin/mix do escript.build
+    runHook postBuild
+  '';
+
   meta = {
     homepage = "https://github.com/elixir-lang/ex_doc";
     description = ''
