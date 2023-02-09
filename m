From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/apache-httpd: formating the config file
Date: Thu, 09 Feb 2023 18:45:37 +0000
Message-ID: <215558.patch.00fbff30f7c5@nixpkgs.nixlore.dev>
In-Reply-To: <215558@nixpkgs.nixlore.dev>
References: <215558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215558/commits/00fbff30f7c5c635dd21abf8766e76965bba17a4
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/apache-httpd/default.nix |  2 +-
 pkgs/build-support/writers/default.nix            | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 588f5ee4d003..5845d893c273 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -283,7 +283,7 @@ let
   ;
 
 
-  confFile = pkgs.writeText "httpd.conf" ''
+  confFile = pkgs.writers.writeHttpdConfig "httpd.conf" ''
 
     ServerRoot ${pkg}
     ServerName ${config.networking.hostName}
diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index 2c26f350fbd7..14e7146ef748 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -219,6 +219,21 @@ let
   writeJSBin = name:
     writeJS "/bin/${name}";
 
+  awkFormatHttpd = builtins.toFile "awkFormat-httpd.awk" ''
+    awk -f
+    {sub(/^[ \t]+/,"");idx=0}
+    /<[^\/]/{ctx++;idx=1}
+    /<\//{ctx--}
+    {id="";for(i=idx;i<ctx;i++)id=sprintf("%s%s", id, "\t");printf "%s%s\n", id, $0}
+  '';
+
+  writeHttpdConfig = name: text: pkgs.runCommand name {
+    inherit text;
+    passAsFile = [ "text" ];
+  } /* sh */ ''
+    ${pkgs.gawk}/bin/awk -f ${awkFormatHttpd} "$textPath" | ${pkgs.gnused}/bin/sed '/^\s*$/d' > $out
+  '';
+
   awkFormatNginx = builtins.toFile "awkFormat-nginx.awk" ''
     awk -f
     {sub(/^[ \t]+/,"");idx=0}
