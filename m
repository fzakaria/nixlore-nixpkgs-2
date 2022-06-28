From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update nginx
Date: Tue, 28 Jun 2022 22:39:59 +0000
Message-ID: <179055.rc909057093@nixpkgs.nixlore.dev>
In-Reply-To: <179055.rc908872689@nixpkgs.nixlore.dev>
References: <179055@nixpkgs.nixlore.dev> <179055.rc908872689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179055#discussion_r909057093
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-sandbox.nix b/nixos/tests/nginx-sandbox.nix
> @@ -10,6 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>      nixpkgs.overlays = [
>        (self: super: {
>          nginx-lua = super.nginx.override {
> +          pcre = pkgs.pcre;

our lua module is a bit out of date (we have 0.10.15, newest seems 0.10.21), but there's also https://github.com/openresty/lua-nginx-module/issues/1984
