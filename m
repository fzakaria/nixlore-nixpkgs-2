From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:29:46 +0000
Message-ID: <243050.rc1261042483@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.c944da85cdf2@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.c944da85cdf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261042483
X-GitHub-Login: misuzu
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

This is used by nginx and should be probably be done in the module, but I'm still not sold on the idea of nginx integration. Any gains from this change will be noticeable only on very high load, like 1000s of requests, but the libretranslate itself is really slow and it's going to be a bottleneck much sooner. The usage of mentioned proxy_cache (which could actually improve performance) will make this change obsolete as well.
