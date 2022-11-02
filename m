From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/50] go-neb: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:41 +0000
Message-ID: <199243.patch.954b86538a83@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/954b86538a83f2bd06cd078e06a48d5863001a3c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/go-neb/default.nix        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/go-neb/default.nix b/pkgs/applications/networking/instant-messengers/go-neb/default.nix
index e554f631920b..33799789abf0 100644
--- a/pkgs/applications/networking/instant-messengers/go-neb/default.nix
+++ b/pkgs/applications/networking/instant-messengers/go-neb/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests, olm }:
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, olm, updateGolangSysHook }:
 
 buildGoModule {
   pname = "go-neb";
@@ -12,9 +12,11 @@ buildGoModule {
 
   subPackages = [ "." ];
 
+  nativeBuildInputs = [ updateGolangSysHook ];
+
   buildInputs = [ olm ];
 
-  vendorSha256 = "sha256-5Vg7aUkqiFIQuxmsDOJjvXoeA5NjMoBoD0XBhC+o4GA=";
+  vendorSha256 = "sha256-TgOiMcUTmeFJ3yB9z5ovPaoys3PdbMIeP8J6+4GThBk=";
 
   doCheck = false;
 
