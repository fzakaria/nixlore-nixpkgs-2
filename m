From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kapp: fix version
Date: Wed, 21 Sep 2022 08:29:01 +0000
Message-ID: <192212.patch.171a947b6396@nixpkgs.nixlore.dev>
In-Reply-To: <192212@nixpkgs.nixlore.dev>
References: <192212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192212/commits/171a947b63967b0e0805203190f8a55573de1d8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/kapp/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/kapp/default.nix b/pkgs/tools/networking/kapp/default.nix
index 1eb04c26b8d3..4fa735909e7a 100644
--- a/pkgs/tools/networking/kapp/default.nix
+++ b/pkgs/tools/networking/kapp/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, kapp }:
 buildGoModule rec {
   pname = "kapp";
   version = "0.53.0";
@@ -15,7 +15,7 @@ buildGoModule rec {
   subPackages = [ "cmd/kapp" ];
 
   ldflags = [
-    "-X github.com/k14s/kapp/pkg/kapp/version.Version=${version}"
+    "-X github.com/vmware-tanzu/carvel-kapp/pkg/kapp/version.Version=${version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -27,6 +27,9 @@ buildGoModule rec {
     done
   '';
 
+  passthru.tests.version = testers.testVersion {
+  };
+
   meta = with lib; {
     description = "CLI tool that encourages Kubernetes users to manage bulk resources with an application abstraction for grouping";
     homepage = "https://get-kapp.io";
