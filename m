From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldef: 0.12.7 -> 0.16.4
Date: Sun, 27 Aug 2023 20:06:33 +0000
Message-ID: <251848.patch.7619eb3b4429@nixpkgs.nixlore.dev>
In-Reply-To: <251848@nixpkgs.nixlore.dev>
References: <251848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251848/commits/7619eb3b44297b75239d8b7b3f1885d359f705ce
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/k0kubun/sqldef/compare/v0.12.7...v0.16.4

Changelog: https://github.com/k0kubun/sqldef/blob/v0.16.4/CHANGELOG.md
---
 pkgs/development/tools/sqldef/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/sqldef/default.nix b/pkgs/development/tools/sqldef/default.nix
index fd188891ab3b9..6ce1d02e9f856 100644
--- a/pkgs/development/tools/sqldef/default.nix
+++ b/pkgs/development/tools/sqldef/default.nix
@@ -1,25 +1,30 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, libpg_query, xxHash, postgresql }:
 
 buildGoModule rec {
   pname = "sqldef";
-  version = "0.12.7";
+  version = "0.16.4";
 
   src = fetchFromGitHub {
     owner = "k0kubun";
-    repo = pname;
+    repo = "sqldef";
     rev = "v${version}";
-    sha256 = "sha256-HyM2HTdQgH+2vFe+1q02zmaD/A1M5h6Z56Wff9qxaHM=";
+    hash = "sha256-HQ6WyeKYRd+pY/P2Bsu7W2eMjgpjUhbwEFE7bADrxDY=";
   };
 
-  vendorSha256 = "sha256-T1Kdtpm90fy93mYWQz13k552wWGB96BOeN8NtTuuj0c=";
+  proxyVendor = true;
+
+  vendorHash = "sha256-YdZo2XN+425s0K/3COqQx3g1Bpus4uWiwnzrYJ8qdOM=";
+
+  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
   # The test requires a running database
   doCheck = false;
 
   meta = with lib; {
     description = "Idempotent SQL schema management tool";
-    license = with licenses; [ mit /* for everythnig except parser */  asl20 /* for parser */ ];
+    license = with licenses; [ mit /* for everything except parser */  asl20 /* for parser */ ];
     homepage = "https://github.com/k0kubun/sqldef";
+    changelog = "https://github.com/k0kubun/sqldef/blob/v${version}/CHANGELOG.md";
     maintainers = with maintainers; [ kgtkr ];
   };
 }
