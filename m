From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Thu, 18 Nov 2021 21:24:14 +0000
Message-ID: <146515.rc752635900@nixpkgs.nixlore.dev>
In-Reply-To: <146515.rc752512304@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.rc752512304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r752635900
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -264,8 +264,9 @@ This provides us with some useful documentation for using our packages.  However
>  {
>    packageOverrides = pkgs: with pkgs; rec {
>      myProfile = writeText "my-profile" ''
> -      export PATH=$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
> -      export MANPATH=$HOME/.nix-profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
> +      if [ -z "$XDG_DATA_HOME" ]; then XDG_DATA_HOME=$HOME/.local/share; fi

True, totally forgot about that!
