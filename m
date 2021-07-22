From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-haskell.nix: add agda packages and test to jobset
Date: Thu, 22 Jul 2021 14:22:25 +0000
Message-ID: <130263.rc674844691@nixpkgs.nixlore.dev>
In-Reply-To: <130263.rc674806640@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev> <130263.rc674806640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263#discussion_r674844691
X-GitHub-Login: turion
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

Ok, but then let's set `hydraPlatforms = none` in the agda builder. I'll try to do that in an MR, and you can tell me whether it's working.
