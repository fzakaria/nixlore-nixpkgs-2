From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix.agent2: minor cleanup
Date: Mon, 29 Mar 2021 21:29:20 +0000
Message-ID: <117982.patch.792148e81781@nixpkgs.nixlore.dev>
In-Reply-To: <117982@nixpkgs.nixlore.dev>
References: <117982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117982/commits/792148e817813f3bb70f9335ea337c1f3be6a489
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/agent2.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index 741a880a8616..c2b6c0bb54b6 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -10,9 +10,11 @@ import ./versions.nix ({ version, sha256 }:
       inherit sha256;
     };
 
+    modRoot = "src/go";
+
     vendorSha256 = "1ral3xg58x0lf5vl839nlabf443yzqnbrlzm0q127mvv412f5ajc";
 
-    nativeBuildInputs = [ autoreconfHook pkg-config];
+    nativeBuildInputs = [ autoreconfHook pkg-config ];
     buildInputs = [ libiconv openssl pcre zlib ];
 
     inherit (buildGoModule.go) GOOS GOARCH;
@@ -37,10 +39,9 @@ import ./versions.nix ({ version, sha256 }:
     '';
 
     # zabbix build process is complex to get right in nix...
-    # we need to manipulate a number of things for their build
-    # system to properly work
+    # use automake to build the go project ensuring proper access to the go vendor directory
     buildPhase = ''
-      cp -r vendor src/go/vendor
+      cd ../..
       make
     '';
 
@@ -49,13 +50,6 @@ import ./versions.nix ({ version, sha256 }:
       install -Dm0755 src/go/bin/zabbix_agent2 $out/bin/zabbix_agent2
     '';
 
-    # run `go mod vendor` from the correct directory
-    overrideModAttrs = (_oldAttrs : {
-      preConfigure = ''
-        cd src/go
-        '';
-    });
-
     meta = with lib; {
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";
       homepage = "https://www.zabbix.com/";
