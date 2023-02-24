From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Fri, 24 Feb 2023 09:32:27 +0000
Message-ID: <146515.rc1116723393@nixpkgs.nixlore.dev>
In-Reply-To: <146515.rc754671995@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.rc754671995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r1116723393
X-GitHub-Login: ambroisie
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
> +      XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
> +      export PATH=$XDG_DATA_HOME/nix/profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
> +      export MANPATH=$XDG_DATA_HOME/nix/profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man

Shouldn't it be `XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}`?
