From: =?utf-8?q?Robin_G=C3=B6gge?= <r.goegge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-buildx: pass version to ldflags
Date: Mon, 13 Jun 2022 19:12:17 +0000
Message-ID: <177560.patch.c673e1ff023f@nixpkgs.nixlore.dev>
In-Reply-To: <177560@nixpkgs.nixlore.dev>
References: <177560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177560/commits/c673e1ff023fb30ef4ee5506287c8947da94aa78
X-GitHub-Login: rgo3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change `docker buildx version` behaves as
expected. Fixes #177540.

Signed-off-by: Robin Gögge <r.goegge@gmail.com>
---
 pkgs/applications/virtualization/docker/buildx.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
index e98eb404b9c7..b9d5a3e9275d 100644
--- a/pkgs/applications/virtualization/docker/buildx.nix
+++ b/pkgs/applications/virtualization/docker/buildx.nix
@@ -13,6 +13,12 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
+  ldflags = [
+    "-w" "-s"
+    "-X github.com/docker/buildx/version.Package=github.com/docker/buildx"
+    "-X github.com/docker/buildx/version.Version=v${version}"
+  ];
+
   installPhase = ''
     install -D $GOPATH/bin/buildx $out/libexec/docker/cli-plugins/docker-buildx
   '';
