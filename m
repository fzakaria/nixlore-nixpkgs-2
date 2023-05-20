From: "Jules Lamur" <contact@juleslamur.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: fix build of module spnego-http-auth
Date: Sat, 20 May 2023 14:31:09 +0000
Message-ID: <233029.patch.dcb2cc849eb2@nixpkgs.nixlore.dev>
In-Reply-To: <233029@nixpkgs.nixlore.dev>
References: <233029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233029/commits/dcb2cc849eb2cf158aca419f1cecf1202d5409eb
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index aa070df188c4..9e18e774c6cf 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -15,6 +15,7 @@
 , geoip
 , libbsd
 , libiconv
+, libkrb5
 , libmaxminddb
 , libmodsecurity
 , libuuid
@@ -782,6 +783,8 @@ let self = {
       sha256 = "05rw3a7cv651951li995r5l1yzz6kwkm2xpbd59jsfzd74bw941i";
     };
 
+    inputs = [ libkrb5 ];
+
     meta = with lib; {
       description = "SPNEGO HTTP Authentication Module";
       homepage = "https://github.com/stnoonan/spnego-http-auth-nginx-module";
