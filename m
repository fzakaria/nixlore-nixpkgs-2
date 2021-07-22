From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-haskell.nix: add agda packages and test to jobset
Date: Thu, 22 Jul 2021 13:48:48 +0000
Message-ID: <130263.rc674812698@nixpkgs.nixlore.dev>
In-Reply-To: <130263.rc674806640@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev> <130263.rc674806640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263#discussion_r674812698
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/iowa-stdlib/default.nix b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
> @@ -26,6 +26,8 @@ mkDerivation (rec {
>      platforms = lib.platforms.unix;
>      # broken since Agda 2.6.1
>      broken = true;
> +    # remove once unbroken
> +    hydraPlatforms = lib.platforms.none;

It is not necessary, but it reduces the noise on Hydra quite a bit. For haskell we do something like you are suggesting via `hackage2nix`, you could probably do it in your builder, yeah.
