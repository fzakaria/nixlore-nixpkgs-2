From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/networking/cluster/pv-migrate/default.nix
Date: Thu, 12 Jan 2023 15:28:11 +0000
Message-ID: <210373.patch.37b7d4da729e@nixpkgs.nixlore.dev>
In-Reply-To: <210373@nixpkgs.nixlore.dev>
References: <210373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210373/commits/37b7d4da729e7fc7db9525445fd4b40fcbead25b
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/cluster/pv-migrate/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/pv-migrate/default.nix b/pkgs/applications/networking/cluster/pv-migrate/default.nix
index e9880acdae9a..0ebb08337ccf 100644
--- a/pkgs/applications/networking/cluster/pv-migrate/default.nix
+++ b/pkgs/applications/networking/cluster/pv-migrate/default.nix
@@ -20,12 +20,9 @@ buildGoModule rec {
     "-w"
     "-X main.version=v${version}"
     "-X main.commit=${src.rev}"
+    "-X main.date=1970-01-01-00:00:01"
   ];
 
-  preBuild = ''
-    ldflags+=" -X main.date=1970-01-01-00:00:01"
-  '';
-
   meta = with lib; {
     description = "CLI tool to easily migrate Kubernetes persistent volumes ";
     homepage = "https://github.com/utkuozdemir/pv-migrate";
