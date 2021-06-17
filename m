From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/networking/cluster/linkerd/default.nix
Date: Thu, 17 Jun 2021 01:15:12 +0000
Message-ID: <127154.patch.d075214de99f@nixpkgs.nixlore.dev>
In-Reply-To: <127154@nixpkgs.nixlore.dev>
References: <127154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127154/commits/d075214de99f2e58417f81353d456272857f6553
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jnetod <49963580+jnetod@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/linkerd/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
index ef88a3c79dbe..07c042bc9c0c 100644
--- a/pkgs/applications/networking/cluster/linkerd/default.nix
+++ b/pkgs/applications/networking/cluster/linkerd/default.nix
@@ -26,15 +26,6 @@ let generic = { channel, version, sha256, vendorSha256 }:
       env GOFLAGS="" go generate ./viz/static
     '';
 
-    buildFlagsArray = [
-      "-tags=prod"
-    ];
-
-    ldflags = [
-      "-s" "-w"
-      "-X github.com/linkerd/linkerd2/pkg/version.Version=${src.rev}"
-    ];
-
     nativeBuildInputs = [ installShellFiles ];
 
     postInstall = ''
