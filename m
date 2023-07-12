From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:41:55 +0000
Message-ID: <243050.rc1261054501@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261042483@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261042483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261054501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
> @@ -83,6 +84,20 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "libretranslate" ];
>  
> +  passthru = {
> +    static-compressed = pkgs.runCommand "libretranslate-data-compressed" {

Any other web server can use this, too and having things cached from the module is not as easy as here.

> Any gains from this change will be noticeable only on very high load, like 1000s of requests,

No, serving compressed assets is worth it from the first request and not having to compress them on requests is faster. A simple 800kb css file can easily be compressed to 100kb which is a massive saving. Also compressing once on a higher level and then serve that until the next update which saves computation.
