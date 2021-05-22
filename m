From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] beam/fetchMixDeps: allow adding patches
Date: Sat, 22 May 2021 18:24:15 +0000
Message-ID: <124055.patch.50bc40ee57ee@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055/commits/50bc40ee57ee56583aa305a41ed37a29b9c9a731
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to modify e.g. a few things in the `plausible` package to get it
running properly.
---
 pkgs/development/beam-modules/fetch-mix-deps.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
index 73365bd1a93e..0c6f4e35a90e 100644
--- a/pkgs/development/beam-modules/fetch-mix-deps.nix
+++ b/pkgs/development/beam-modules/fetch-mix-deps.nix
@@ -7,6 +7,7 @@
 , mixEnv ? "prod"
 , debug ? false
 , meta ? { }
+, patches ? []
 , ...
 }@attrs:
 
@@ -36,6 +37,8 @@ stdenvNoCC.mkDerivation (attrs // {
     runHook postConfigure
   '';
 
+  inherit patches;
+
   dontBuild = true;
 
   installPhase = attrs.installPhase or ''
