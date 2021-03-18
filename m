From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] github-runner: add pre and post hooks to checkPhase
Date: Thu, 18 Mar 2021 20:01:24 +0000
Message-ID: <116775.patch.a12d9d8a9b99@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/a12d9d8a9b99a0fa087733d7ce64587432a25ab7
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index cd82a8f4f1c1..31298c540cc6 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -169,6 +169,8 @@ stdenv.mkDerivation rec {
   checkInputs = [ git ];
 
   checkPhase = ''
+    runHook preCheck
+
     mkdir -p _layout/externals
     ln -s ${nodejs-12_x} _layout/externals/node12
 
@@ -180,6 +182,8 @@ stdenv.mkDerivation rec {
       -p:RunnerVersion="${version}" \
       -p:GitInfoCommitHash="${src.rev}" \
       src/dir.proj
+
+    runHook postCheck
   '';
 
   installPhase = ''
