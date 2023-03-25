From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bat: 0.22.1 -> 0.23.0
Date: Sat, 25 Mar 2023 10:13:23 +0000
Message-ID: <223037.patch.35272957f5dc@nixpkgs.nixlore.dev>
In-Reply-To: <223037@nixpkgs.nixlore.dev>
References: <223037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223037/commits/35272957f5dc1da9f82be9975f5ab6fc68e8bb0f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sharkdp/bat/compare/v0.22.1...v0.23.0

Changelog: https://github.com/sharkdp/bat/raw/v0.23.0/CHANGELOG.md
---
 pkgs/tools/misc/bat/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
index 81870cd492f1..31f86098a0b3 100644
--- a/pkgs/tools/misc/bat/default.nix
+++ b/pkgs/tools/misc/bat/default.nix
@@ -8,30 +8,19 @@
 , libiconv
 , installShellFiles
 , makeWrapper
-, fetchpatch
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "bat";
-  version = "0.22.1";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "sharkdp";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-xkGGnWjuZ5ZR4Ll+JwgWyKZFboFZ6HKA8GviR3YBAnM=";
+    hash = "sha256-cGHxB3Wp8yEcJBMtSOec6l7iBsMLhUtJ7nh5fijnWZs=";
   };
-  cargoSha256 = "sha256-ye6GH4pcI9h1CNpobUzfJ+2WlqJ98saCdD77AtSGafg=";
-
-  cargoPatches = [
-    # merged upstream in https://github.com/sharkdp/bat/pull/2399
-    (fetchpatch {
-      name = "disable-completion-of-cache-subcommand.patch";
-      url = "https://github.com/sharkdp/bat/commit/b6b9d3a629bd9b08725df2a4e7b92c3023584a89.patch";
-      hash = "sha256-G4LajO09+qfhpr+HRvAHCuE9EETit2e16ZEyAtz26B4=";
-      excludes = [ "CHANGELOG.md" ];
-    })
-  ];
+  cargoHash = "sha256-wZNdYGCLKD80gV1QUTgKsFSNYkbDubknPB3e6dsyEgs=";
 
   nativeBuildInputs = [ pkg-config installShellFiles makeWrapper ];
 
