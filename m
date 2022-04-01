From: "arriven" <20084245+Arriven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golangci-lint: switch to be buit with go1.18
Date: Fri, 01 Apr 2022 10:40:57 +0000
Message-ID: <166801.patch.6bd27f78f0d3@nixpkgs.nixlore.dev>
In-Reply-To: <166801@nixpkgs.nixlore.dev>
References: <166801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166801/commits/6bd27f78f0d3edf25efcf93f808057b1fa98d1f6
X-GitHub-Login: arriven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's an upstream but that makes golangci-lint crash on go1.18 if built with go1.17 or lower ([upstream issue](https://github.com/golangci/golangci-lint/issues/2649))
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6064543e4bc..435595ae3c76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23136,7 +23136,9 @@ with pkgs;
 
   golint = callPackage ../development/tools/golint { };
 
-  golangci-lint = callPackage ../development/tools/golangci-lint { };
+  golangci-lint = callPackage ../development/tools/golangci-lint {
+    buildGoModule = buildGo118Module;
+  };
 
   gocyclo = callPackage ../development/tools/gocyclo { };
 
