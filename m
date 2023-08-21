From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: init at 0.2.7
Date: Mon, 21 Aug 2023 18:10:49 +0000
Message-ID: <250584.rc1300478076@nixpkgs.nixlore.dev>
In-Reply-To: <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
References: <250584@nixpkgs.nixlore.dev> <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250584#discussion_r1300478076
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, pkgs }:
> +pkgs.buildGo118Module {
> +  version = "0.2.7";
> +  pname = "ssl-proxy";
> +
> +  src = builtins.fetchTarball {
> +    url = "https://github.com/suyashkumar/ssl-proxy/archive/refs/tags/v0.2.7.tar.gz";

opt in for the usage of `rec` or `finalAttrs` for version strings in the URL, saves you (or any future maintainers) the trouble of updating two separate strings in the future

additionally, you *probably* want to use fetchFromGitHub instead of fetchTarball here
