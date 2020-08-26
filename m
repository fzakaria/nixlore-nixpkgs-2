From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Wed, 26 Aug 2020 19:44:26 +0000
Message-ID: <96191.c681086151@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681086151
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 
```
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 6ec5b0a7851..6dc115a1335 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation {
     "--with-threads"
     "--with-pcre-jit"
     "--http-log-path=/var/log/nginx/access.log"
-    "--error-log-path=/var/log/nginx/error.log"
+    "--error-log-path=stderr"
     "--pid-path=/var/log/nginx/nginx.pid"
     "--http-client-body-temp-path=/var/cache/nginx/client_body"
     "--http-proxy-temp-path=/var/cache/nginx/proxy"
```
error create cache dirs:
```
2020/08/26 22:39:07 [notice] 57365#57365: ModSecurity-nginx v1.0.1 (rules loaded inline/local/remote: 0/0/0)
2020/08/26 22:39:07 [emerg] 57365#57365: mkdir() "/var/cache/nginx/client_body" failed (2: No such file or directory)
```
Need remove `--http-...-temp-path` options
