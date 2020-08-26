From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Wed, 26 Aug 2020 17:33:22 +0000
Message-ID: <96191.c681021557@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681021557
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @flokli @aanderse is it possible to add this variant?
```
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 6ec5b0a7851..ac7620b91b8 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -5,6 +5,7 @@
 , withStream ? true
 , withMail ? false
 , withPerl ? true
+, withoutRootless ? true
 , modules ? []
 , ...
 }:
@@ -69,6 +70,7 @@ stdenv.mkDerivation {
     "--with-http_stub_status_module"
     "--with-threads"
     "--with-pcre-jit"
+  ] ++ optionals withoutRootless [
     "--http-log-path=/var/log/nginx/access.log"
     "--error-log-path=/var/log/nginx/error.log"
     "--pid-path=/var/log/nginx/nginx.pid"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 619f74c9602..13e7dad4307 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16438,6 +16438,10 @@ in
     modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders nginxModules.shibboleth ];
   };

+  nginxRootless = nginxStable.override {
+    withoutRootless = false;
+  };
+
   libmodsecurity = callPackage ../tools/security/libmodsecurity { };

   ngircd = callPackage ../servers/irc/ngircd { };
```

```
./result/bin/nginx -V 2>&1 | sed -e 's|--|\n--|g'
```
```
nginx version: nginx/1.18.0
built by gcc 9.3.0 (GCC)
built with OpenSSL 1.1.1g  21 Apr 2020
TLS SNI support enabled
configure arguments:
--prefix=/nix/store/kkvxhll0jgxfzk48byykrysadb14imsk-nginx-1.18.0
--with-http_ssl_module
--with-http_v2_module
--with-http_realip_module
--with-http_addition_module
--with-http_xslt_module
--with-http_geoip_module
--with-http_sub_module
--with-http_dav_module
--with-http_flv_module
--with-http_mp4_module
--with-http_gunzip_module
--with-http_gzip_static_module
--with-http_auth_request_module
--with-http_random_index_module
--with-http_secure_link_module
--with-http_degradation_module
--with-http_stub_status_module
--with-threads
--with-pcre-jit
--with-stream
--with-stream_geoip_module
--with-stream_realip_module
--with-stream_ssl_module
--with-stream_ssl_preread_module
--with-http_image_filter_module
--with-file-aio
--add-module=/nix/store/dr6n543igdhj589qirfh36m5a5fcg47d-rtmp
--add-module=/nix/store/6pb7j6kymf3y4xs5blp3g8mwin2j22kk-dav
--add-module=/nix/store/y39g23fn8ikzcd1iy3b1bclqwjk2qmxd-moreheaders

```
