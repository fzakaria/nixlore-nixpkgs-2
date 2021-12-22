From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collectd: validate config at build time
Date: Wed, 22 Dec 2021 15:39:52 +0000
Message-ID: <151765.rc773982648@nixpkgs.nixlore.dev>
In-Reply-To: <151765.patch.ca8d61784710@nixpkgs.nixlore.dev>
References: <151765@nixpkgs.nixlore.dev> <151765.patch.ca8d61784710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151765#discussion_r773982648
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
> @@ -43,6 +52,16 @@ in {
>    options.services.collectd = with types; {
>      enable = mkEnableOption "collectd agent";
>  
> +    validateConfig = mkOption {
> +      default = true;

I wonder if we should do `default = stdenv.hostPlatform == stdenv.buildPlatform;`? (And `defaultText = "stdenv.hostPlatform == stdenv.buildPlatform"`?). (Not important to me, and I don't know how other modules handle this.)
