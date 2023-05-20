From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go365: 1.4 -> 2.0
Date: Sat, 20 May 2023 21:13:45 +0000
Message-ID: <233096.patch.a4f499852ba3@nixpkgs.nixlore.dev>
In-Reply-To: <233096@nixpkgs.nixlore.dev>
References: <233096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233096/commits/a4f499852ba38ff6ff0aef7ea577c354db4d42af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/optiv/Go365/compare/refs/tags/v1.4...v2.0

Changelog: https://github.com/optiv/Go365/releases/tag/v2.0
---
 pkgs/tools/security/go365/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/go365/default.nix b/pkgs/tools/security/go365/default.nix
index db075745edeb..381df6d74629 100644
--- a/pkgs/tools/security/go365/default.nix
+++ b/pkgs/tools/security/go365/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "go365";
-  version = "1.4";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "optiv";
     repo = "Go365";
-    rev = version;
-    sha256 = "0dh89hf00fr62gjdw2lb1ncdxd26nvlsh2s0i6981bp8xfg2pk5r";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jmsbZrqc6XogUhuEWcU59v88id2uLqN/68URwylzWZI=";
   };
 
-  vendorSha256 = "0fx2966xfzmi8yszw1cq6ind3i2dvacdwfs029v3bq0n8bvbm3r2";
+  vendorHash = "sha256-Io+69kIW4DV2EkA73pjaTcTRbDSYBf61R7F+141Jojs=";
 
   postInstall = lib.optionalString (!stdenv.isDarwin) ''
     mv $out/bin/Go365 $out/bin/$pname
@@ -24,6 +24,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Office 365 enumeration tool";
     homepage = "https://github.com/optiv/Go365";
+    changelog = "https://github.com/optiv/Go365/releases/tag/v${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
     mainProgram = "Go365";
