From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall-grafana: Fix Prelude dependency.
Date: Sat, 06 Nov 2021 18:44:28 +0000
Message-ID: <144915.patch.45f5fde114e9@nixpkgs.nixlore.dev>
In-Reply-To: <144915@nixpkgs.nixlore.dev>
References: <144915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144915/commits/45f5fde114e95e3fa8d0848a4aa8c12b4f60cb42
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At init, dhall-grafana would not compile because it has a dependency
on Prelude version 19.  Upstream merged a patch to bring it's Prelude
dependency up to nixpkgs.
---
 pkgs/development/dhall-modules/dhall-grafana.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/dhall-modules/dhall-grafana.nix b/pkgs/development/dhall-modules/dhall-grafana.nix
index dcb9645f66f9..e1ac161a1533 100644
--- a/pkgs/development/dhall-modules/dhall-grafana.nix
+++ b/pkgs/development/dhall-modules/dhall-grafana.nix
@@ -4,8 +4,8 @@ buildDhallGitHubPackage {
   name = "grafana";
   owner = "weeezes";
   repo = "dhall-grafana";
-  # 2021-11-05
-  rev = "bf2f8c8ab44682c8cef4fdce2d2f7fbeb0cfe162";
-  sha256 = "0h1l39kj49yvadpbw6jw3mc7qzsmhxlqqpx3cgnr9f063nh73f96";
+  # 2021-11-06
+  rev = "9ee0bb643f01db6d9935cf7df1914c32a92730b4";
+  sha256 = "0a123r5a33p8kaqs68rx2ycjr72xvxcpcmvpqxgb2jb05mnjj540";
   dependencies = [ dhallPackages.Prelude ];
 }
