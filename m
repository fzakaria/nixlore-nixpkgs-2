From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update nginx
Date: Tue, 28 Jun 2022 19:54:30 +0000
Message-ID: <179055.rc908885982@nixpkgs.nixlore.dev>
In-Reply-To: <179055.rc908872689@nixpkgs.nixlore.dev>
References: <179055@nixpkgs.nixlore.dev> <179055.rc908872689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179055#discussion_r908885982
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-sandbox.nix b/nixos/tests/nginx-sandbox.nix
> @@ -10,6 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>      nixpkgs.overlays = [
>        (self: super: {
>          nginx-lua = super.nginx.override {
> +          pcre = pkgs.pcre;

lua module is not built with pcre2 support. I was unable to build the latest version of the lua module:
```
...
nginx> checking for execvpe ... found
nginx> ./configure: /nix/store/j3imz21r5hzlpgw599jn1msgfx24h2f4-lua/config: line 514: can't create /nix/store/j3imz21r5hzlpgw599jn1msgfx24h2f4-lua/src/ngx_http_lua_autoconf.h: Permission denied
...
nginx>  src/stream/ngx_stream_ssl_preread_module.c
nginx> make[1]: *** No rule to make target '/nix/store/j3imz21r5hzlpgw599jn1msgfx24h2f4-lua/src/ngx_http_lua_autoconf.h', needed by 'objs/addon/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp.o'.  Stop.
nginx> make[1]: *** Waiting for unfinished jobs....
nginx> make[1]: Leaving directory '/build/nginx-1.22.0'
nginx> make: *** [Makefile:10: build] Error 2
error: builder for '/nix/store/69dnphwla7k6688px8mgbsd24nrb9883-nginx-1.22.0.drv' failed with exit code 2;

```
I don't know how to fix the `ngx_http_lua_autoconf.h` file write error.
