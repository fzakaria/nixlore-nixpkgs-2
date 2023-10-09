From: "Angus Dippenaar" <angusdippenaar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golangci-lint: use go 1.21
Date: Mon, 09 Oct 2023 19:48:40 +0000
Message-ID: <260057.patch.6849c4955164@nixpkgs.nixlore.dev>
In-Reply-To: <260057@nixpkgs.nixlore.dev>
References: <260057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260057/commits/6849c49551645e466e1bdd8f338f1591d751071d
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

golangci-lint supports Go versions lower or equal
to the Go version used to build it.

More info: https://github.com/golangci/golangci-lint/issues/3933
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf4c27b27168..9d16b09f88f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28618,7 +28618,9 @@ with pkgs;
 
   golint = callPackage ../development/tools/golint { };
 
-  golangci-lint = callPackage ../development/tools/golangci-lint { };
+  golangci-lint = callPackage ../development/tools/golangci-lint {
+    buildGoModule = buildGo121Module;
+  };
 
   golangci-lint-langserver = callPackage ../development/tools/golangci-lint-langserver { };
 
