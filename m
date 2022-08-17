From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Wed, 17 Aug 2022 19:29:55 +0000
Message-ID: <185987.rc948334964@nixpkgs.nixlore.dev>
In-Reply-To: <185987.rc948270376@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev> <185987.rc948270376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#discussion_r948334964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -37,10 +37,9 @@ let
> [...]
>  
> -      # Allow the user to execute commands at the beginning of the X session.
> -      if test -f ~/.xprofile; then
> -          source ~/.xprofile
> -      fi
> +      # Source profiles similar to https://github.com/sddm/sddm/blob/develop/data/scripts/Xsession
> +      [ -f .profile ] && . .profile
> +      [ -f .xprofile ] && . .xprofile

I moved it and used `test` like the rest of the file. I don't know what `ofborg-eval` is but it's failing and I can't figure out why. The code works and the other checks are passing. Is it required to pass for a merge?
