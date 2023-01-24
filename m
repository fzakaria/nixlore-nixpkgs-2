From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] shadow: only use tcb where available
Date: Tue, 24 Jan 2023 17:22:36 +0000
Message-ID: <210259.rc1085651636@nixpkgs.nixlore.dev>
In-Reply-To: <210259.patch.df5b60f945f6@nixpkgs.nixlore.dev>
References: <210259@nixpkgs.nixlore.dev> <210259.patch.df5b60f945f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210259#discussion_r1085651636
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://www.openwall.com/tcb/";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;
> +    platforms = systems.inspect.patterns.isGnu;

Heads up: this broke the https://search.nixos.org import (so it hasn't updated in a week). I made a PR with a quick fix: https://github.com/NixOS/nixos-search/pull/602. Eventually we should figure out how to display patterns properly.
