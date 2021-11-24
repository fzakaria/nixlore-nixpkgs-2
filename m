From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhallPackages.dhall-grafana: Small simplification
Date: Wed, 24 Nov 2021 18:33:54 +0000
Message-ID: <147281.patch.18bea811bf05@nixpkgs.nixlore.dev>
In-Reply-To: <147281@nixpkgs.nixlore.dev>
References: <147281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147281/commits/18bea811bf05a4835f09fc27f14390d1f0c9e167
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dhallPackages.callPackage` can provide the `Prelude` package directly,
and this change uses that to simplify the build for `dhall-grafana`
---
 pkgs/development/dhall-modules/dhall-grafana.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/dhall-modules/dhall-grafana.nix b/pkgs/development/dhall-modules/dhall-grafana.nix
index f06a994a9a4c..d91b9c21895d 100644
--- a/pkgs/development/dhall-modules/dhall-grafana.nix
+++ b/pkgs/development/dhall-modules/dhall-grafana.nix
@@ -1,4 +1,4 @@
-{ dhallPackages, buildDhallGitHubPackage }:
+{ buildDhallGitHubPackage, Prelude }:
 
 buildDhallGitHubPackage {
   name = "grafana";
@@ -7,5 +7,5 @@ buildDhallGitHubPackage {
   # 2021-11-12
   rev = "d5630dc55deacf5100a99802a4df1d9680b263b3";
   sha256 = "01320hpqgr5r4grsydmdl9yznmly1ssnlc9gcwa8rj1ah0a8xlgz";
-  dependencies = [ dhallPackages.Prelude ];
+  dependencies = [ Prelude ];
 }
