From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery: 2.9.2 -> 2.12.2
Date: Mon, 16 May 2022 18:10:39 +0000
Message-ID: <173294.patch.d508513cabc9@nixpkgs.nixlore.dev>
In-Reply-To: <173294@nixpkgs.nixlore.dev>
References: <173294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173294/commits/d508513cabc90dfda5ba7b9275f14050b4a6a07c
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-mockery/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/go-mockery/default.nix b/pkgs/development/tools/go-mockery/default.nix
index b1673ecfe1e3..03b8eb72422e 100644
--- a/pkgs/development/tools/go-mockery/default.nix
+++ b/pkgs/development/tools/go-mockery/default.nix
@@ -2,16 +2,26 @@
 
 buildGoModule rec {
   pname = "go-mockery";
-  version = "2.9.2";
+  version = "2.12.2";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     rev = "v${version}";
-    sha256 = "sha256-+r9he3rlANGusv0vIZPSninaouMftRsfJWnm3VngcXU=";
+    sha256 = "sha256-hBt5qtcQXLXXq2DZM8VymeHrQoRuOAFxOXeColx/bgc=";
   };
 
-  vendorSha256 = "sha256-//V3ia3YP1hPgC1ipScURZ5uXU4A2keoG6dGuwaPBcA=";
+  vendorSha256 = "sha256-/ha6DCJ+vSOmfFJ+rjN6rfQ3GHZF19OQnmHjYRtSY2g=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/vektra/mockery/v2/pkg/config.SemVer=${version}"
+  ];
+
+  doCheck = false;
 
   meta = with lib; {
     homepage = "https://github.com/vektra/mockery";
