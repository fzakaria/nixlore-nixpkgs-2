From: =?utf-8?q?Ho=C3=A0ng_Minh_Th=E1=BA=AFng?= <github@banphim.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hishtory: enable hishtory backend
Date: Tue, 10 Oct 2023 03:48:31 +0000
Message-ID: <260126.patch.50f18d6c723d@nixpkgs.nixlore.dev>
In-Reply-To: <260126@nixpkgs.nixlore.dev>
References: <260126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260126/commits/50f18d6c723dcda923c2607e4feac8473f35168c
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hishtory has a client and a server for self-host purpose. Server is currently not built. This commit enables it
---
 pkgs/shells/hishtory/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/hishtory/default.nix b/pkgs/shells/hishtory/default.nix
index 1d5256e401ac..d840adf074ad 100644
--- a/pkgs/shells/hishtory/default.nix
+++ b/pkgs/shells/hishtory/default.nix
@@ -16,13 +16,14 @@ buildGoModule rec {
 
   vendorHash = "sha256-aXHqPk8iBMbe0NlsY3ZR7iozBGCAKlOOQ23FAD/5hL8=";
 
-  ldflags = [ "-X github.com/ddworken/hishtory/client/lib.Version=${version}" ];
+  ldflags = [ "-X github.com/ddworken/hishtory/client/lib.Version=${version}" "-X main.ReleaseVersion=${version}"];
 
-  excludedPackages = [ "backend/server" ];
+  excludedPackages = [];
 
   postInstall = ''
     mkdir -p $out/share/hishtory
     cp client/lib/config.* $out/share/hishtory
+    mv $out/bin/server $out/bin/hishtory-server
   '';
 
   doCheck = false;
