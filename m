From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/networking/cluster/linkerd/default.nix
Date: Thu, 17 Jun 2021 01:15:11 +0000
Message-ID: <127154.patch.0c2ffe693c55@nixpkgs.nixlore.dev>
In-Reply-To: <127154@nixpkgs.nixlore.dev>
References: <127154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127154/commits/0c2ffe693c554d09b9813be14f97942bab7211a7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jnetod <49963580+jnetod@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/linkerd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
index eeab5a1d02ec..ef88a3c79dbe 100644
--- a/pkgs/applications/networking/cluster/linkerd/default.nix
+++ b/pkgs/applications/networking/cluster/linkerd/default.nix
@@ -16,6 +16,10 @@ let generic = { channel, version, sha256, vendorSha256 }:
     runVend = true;
 
     preBuild = ''
+      buildFlagsArray+=(
+        "-tags=prod"
+        "-ldflags=-s -w -X github.com/linkerd/linkerd2/pkg/version.Version=${src.rev}"
+      )
       env GOFLAGS="" go generate ./pkg/charts/static
       env GOFLAGS="" go generate ./jaeger/static
       env GOFLAGS="" go generate ./multicluster/static
