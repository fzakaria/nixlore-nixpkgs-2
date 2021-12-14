From: "whentze" <muvlon@hentzes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose2: pass version to ldflags
Date: Tue, 14 Dec 2021 08:40:47 +0000
Message-ID: <150648.patch.23fc476f9941@nixpkgs.nixlore.dev>
In-Reply-To: <150648@nixpkgs.nixlore.dev>
References: <150648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150648/commits/23fc476f994170aaf8586457618ba9b0872e2296
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package already has a version in nixpkgs, but reports "dev" when asked via CLI.
With this change, `docker compose version` behaves as expected.
---
 pkgs/applications/virtualization/docker/compose.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
index b155d2deee19..da1e1de42701 100644
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ b/pkgs/applications/virtualization/docker/compose.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-RzAQnuOjT8eMH+rJm+/JrF96PZbCgzDVNPQYUeXPWnY=";
 
+  ldflags = ["-X github.com/docker/compose/v2/internal.Version=${version}"];
+
   doCheck = false;
   installPhase = ''
     install -D $GOPATH/bin/cmd $out/libexec/docker/cli-plugins/docker-compose
