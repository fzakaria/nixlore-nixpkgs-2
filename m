From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.brotli: fix build
Date: Wed, 11 Nov 2020 19:49:18 +0000
Message-ID: <103489.patch.8e97b936ff2b@nixpkgs.nixlore.dev>
In-Reply-To: <103489@nixpkgs.nixlore.dev>
References: <103489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103489/commits/8e97b936ff2b996e10adeedfe9a680eb4847ca4b
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, substituteInPlace needs more than the write
permission to the target file (which it already sets itself) to work.
Just add write permission to anything in the target directory to do
the substitution.
---
 pkgs/servers/http/nginx/modules.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index ae658a7fdd4e..30b37c5127a5 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -40,7 +40,8 @@ in
       rev = "25f86f0bac1101b6512135eac5f93c49c63609e3";
       sha256 = "02hfvfa6milj40qc2ikpb9f95sxqvxk4hly3x74kqhysbdi06hhv";
     }; in pkgs.runCommandNoCC "ngx_brotli-src" {} ''
-      cp -a ${gitsrc} $out
+      cp -r ${gitsrc} $out
+      chmod -R +w "$out"
       substituteInPlace $out/filter/config \
         --replace '$ngx_addon_dir/deps/brotli/c' ${lib.getDev pkgs.brotli}
     '';
