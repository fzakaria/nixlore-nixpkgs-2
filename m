From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avogadro2: 1.94.0 -> 1.95.1
Date: Fri, 08 Oct 2021 15:40:21 +0000
Message-ID: <140975.rc725117762@nixpkgs.nixlore.dev>
In-Reply-To: <140975.rc725113176@nixpkgs.nixlore.dev>
References: <140975@nixpkgs.nixlore.dev> <140975.rc725113176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140975#discussion_r725117762
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/avogadro2/default.nix b/pkgs/applications/science/chemistry/avogadro2/default.nix
> @@ -2,7 +2,15 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  avogadroI18N = fetchFromGitHub {
> +    owner = "OpenChemistry";
> +    repo = "avogadro-i18n";
> +    rev = "3b8a86cc37e988b043d1503d2f11068389b0aca3";

This is crazy. The Cmake script always fetches the head of master, but a commit message notes, that it is not only tied to Avogadro2, but also to avogadrolibs, while it is only used during build of avogadro2 itself. The commit then hints, how diverging avogadrolibs and avogradro2 updates can break everything, but declares it as unlikely to ever happen. I guess pinning this here to the current head of master as of time of writing is the most reasonable thing. :man_shrugging:
