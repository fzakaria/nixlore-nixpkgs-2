From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbix.server-mysql and zabbix.server-pgsql broken on master
Date: Sun, 16 Aug 2020 15:09:37 +0000
Message-ID: <95532.c674538215@nixpkgs.nixlore.dev>
In-Reply-To: <95532@nixpkgs.nixlore.dev>
References: <95532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95532#issuecomment-674538215
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a PR that seems to be fixing a similar issue (https://github.com/NixOS/nixpkgs/pull/90249) after recent-ish pkg-config changes (https://github.com/NixOS/nixpkgs/pull/87705). I adapted the diff like so

```diff
diff --git a/pkgs/servers/monitoring/zabbix/server.nix b/pkgs/servers/monitoring/zabbix/server.nix
index fdf3fd476df..af7fc0cb04d 100644
--- a/pkgs/servers/monitoring/zabbix/server.nix
+++ b/pkgs/servers/monitoring/zabbix/server.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, curl, libevent, libiconv, libxml2, openssl, pcre, zlib
+{ stdenv, fetchurl, autoreconfHook, pkgconfig, curl, libevent, libiconv, libxml2, openssl, pcre, zlib
 , jabberSupport ? true, iksemel
 , ldapSupport ? true, openldap
 , odbcSupport ? true, unixODBC
@@ -25,7 +25,7 @@ in
         inherit sha256;
       };

-      nativeBuildInputs = [ pkgconfig ];
+      nativeBuildInputs = [ autoreconfHook pkgconfig ];
       buildInputs = [
         curl
         libevent
@@ -65,6 +65,14 @@ in
         find database -name data.sql -exec sed -i 's|/usr/bin/||g' {} +
       '';

+      preAutoreconf = ''
+        for i in $(find . -type f -name "*.m4"); do
+          substituteInPlace $i \
+            --replace 'test -x "$PKG_CONFIG"' 'type -P "$PKG_CONFIG" >/dev/null'
+        done
+      '';
+
+
       postInstall = ''
         mkdir -p $out/share/zabbix/database/
         cp -r include $out/
```

and that appears to fix the build but I can't confidently say it is the right solution.
