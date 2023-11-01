From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 01 Nov 2023 07:13:18 +0000
Message-ID: <231951.rc1378462801@nixpkgs.nixlore.dev>
In-Reply-To: <231951.patch.a17e894deec1@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.patch.a17e894deec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1378462801
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-config/default.nix b/pkgs/development/libraries/gnu-config/default.nix
> @@ -23,6 +23,10 @@ in stdenv.mkDerivation {
>    pname = "gnu-config";
>    version = "2023-09-19";
>  
> +  patches = [
> +    ./support-uefi-triples.patch
> +  ];
> +

I'm flattered that you included my patch but since it hasn't been merged upstream I don't think we should do this yet.

Instead I've added `*-*-uefi` to the exception-list: ~https://github.com/NixOS/nixpkgs/pull/235230/commits/54ddd6e1985689752a932247063863d3fa8f43e3~ https://github.com/NixOS/nixpkgs/pull/235230/commits/20a384ee5c642021786bb5981bb613d95273bb6e in https://github.com/NixOS/nixpkgs/pull/235230

If `gnu-config` merges the patch then we can just drop the exception.  If they don't, then the fallout is limited to having an extra exception rather than having to back out the patch (which causes a total rebuild of the entire packageset).
