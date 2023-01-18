From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add gsettings-desktop-schemas to FHS env
Date: Wed, 18 Jan 2023 04:20:00 +0000
Message-ID: <173811.rc1073080970@nixpkgs.nixlore.dev>
In-Reply-To: <173811.rc878936953@nixpkgs.nixlore.dev>
References: <173811@nixpkgs.nixlore.dev> <173811.rc878936953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173811#discussion_r1073080970
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -111,6 +112,9 @@ in buildFHSUserEnv rec {
>      gdk-pixbuf
>      fontconfig
>  
> +    # Hadean Lands dependecies
> +    gsettings-desktop-schemas

I can confirm @Moredread's findings, I'm currently adding `gsettings-desktop-schemas` and `hicolor-icon-theme` to steam's `extraPkgs`, but file pickers are still not working in my games. I get the same issues as above but using the launch command `XDG_DATA_DIRS="$XDG_DATA_DIRS:/usr/share/" %command%` in addition to adding the two packages fixes it. Weird~
