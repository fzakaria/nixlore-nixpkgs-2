From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: allow application/javascript compression
Date: Sat, 23 Sep 2023 20:20:05 +0000
Message-ID: <256962.patch.e8d67b095829@nixpkgs.nixlore.dev>
In-Reply-To: <256962@nixpkgs.nixlore.dev>
References: <256962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256962/commits/e8d67b09582919a519759f805d2b92c8d724fe27
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7a7fb4061eea..dd2d87f91ee1 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -64,6 +64,9 @@ let
     "text/vtt"
     "text/x-component"
     "text/xml"
+    # nginx uses application/javascript for JavaScript
+    # https://hg.nginx.org/nginx/file/tip/conf/mime.types
+    "application/javascript"
   ];
 
   defaultFastcgiParams = {
