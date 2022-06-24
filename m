From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] runitor: 0.9.2 -> 0.10.1
Date: Fri, 24 Jun 2022 21:42:22 +0000
Message-ID: <178897.patch.6902545bde9b@nixpkgs.nixlore.dev>
In-Reply-To: <178897@nixpkgs.nixlore.dev>
References: <178897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178897/commits/6902545bde9bcf399f049a15bd708a24534ba979
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- New functionality
- No breaking changes
- Requires Go 1.18

0.9.2  -> 0.10.0
(cherry picked from commit ca0e288de3d4128f3af24da0e0d7b7b9127685c2)

0.10.0 -> 0.10.1
(cherry picked from commit 1f9c7f33930a657c0c7b0500a097f8c38d474832)
---
 pkgs/tools/system/runitor/default.nix | 15 +++------------
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/system/runitor/default.nix b/pkgs/tools/system/runitor/default.nix
index 5bb821afdaf1..1108362010ca 100644
--- a/pkgs/tools/system/runitor/default.nix
+++ b/pkgs/tools/system/runitor/default.nix
@@ -1,30 +1,21 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, runitor }:
+{ lib, buildGoModule, fetchFromGitHub, fetchpatch, testers, runitor }:
 
 buildGoModule rec {
   pname = "runitor";
-  version = "0.9.2";
+  version = "0.10.1";
   vendorSha256 = null;
 
   src = fetchFromGitHub {
     owner = "bdd";
     repo = "runitor";
     rev = "v${version}";
-    sha256 = "sha256-LuCxn4j0MlnJjSh3d18YNzNrtbqtMPxgkZttqKUGJd4";
+    sha256 = "sha256-qqfaA1WAHkuiyzyQbrSvnmwuRXElArErJ6PtLPOxzsg=";
   };
 
   ldflags = [
     "-s" "-w" "-X main.Version=v${version}"
   ];
 
-  # TODO(cole-h):
-  # End-to-end tests requiring localhost networking currently under
-  # OfBorg's Linux builders, while passing under Darwin.
-  #
-  # Ref: https://github.com/NixOS/nixpkgs/pull/170566#issuecomment-1114034891
-  #
-  # Temporarily disable tests.
-  doCheck = false;
-
   passthru.tests.version = testers.testVersion {
     package = runitor;
     command = "runitor -version";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcb2ce627f8d..634890ef1e74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34552,7 +34552,7 @@ with pkgs;
 
   runit = callPackage ../tools/system/runit { };
 
-  runitor = callPackage ../tools/system/runitor { };
+  runitor = callPackage ../tools/system/runitor { buildGoModule = buildGo118Module; };
 
   refind = callPackage ../tools/bootloaders/refind { };
 
