From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Tue, 25 Apr 2023 05:54:49 +0000
Message-ID: <227914.rc1176035677@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1174987092@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1174987092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1176035677
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix b/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +, mkKaemDerivation
> +, fetchurl
> +, callPackage
> +, mes
> +}:
> +let
> +  version = "unstable-2023-04-20";
> +  src = builtins.fetchTarball {

I think fetching a NAR could be a good option. To show it in action I've made a small repo to repackage and publish the minimal source files as NARs. Happy to potentially move the repo to a more maintainable location if that would be the idea https://github.com/emilytrau/bootstrap-tools-nar-mirror/releases/tag/2023-04-25
