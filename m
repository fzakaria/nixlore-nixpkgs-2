From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polaris: fix Os error 24: 'Too many open files' in checkPhase
Date: Tue, 12 Jul 2022 23:59:58 +0000
Message-ID: <181297.patch.02906974ec37@nixpkgs.nixlore.dev>
In-Reply-To: <181297@nixpkgs.nixlore.dev>
References: <181297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181297/commits/02906974ec37d5a85bcdfe023f50b9a86ff9a391
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set the ulimit to 4096, the default used by Darwin since #173657
---
 pkgs/servers/polaris/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
index fb9384ea0518..da53dc99252a 100644
--- a/pkgs/servers/polaris/default.nix
+++ b/pkgs/servers/polaris/default.nix
@@ -38,6 +38,11 @@ rustPlatform.buildRustPackage rec {
     cp -a docs/swagger $out/share/polaris-swagger
   '';
 
+  preCheck = ''
+    # 'Err' value: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
+    ulimit -n 4096
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = with lib; {
