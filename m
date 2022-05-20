From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add gsettings-desktop-schemas to FHS env
Date: Fri, 20 May 2022 22:43:02 +0000
Message-ID: <173811.rc878582018@nixpkgs.nixlore.dev>
In-Reply-To: <173811.patch.5d89f3c0fa15@nixpkgs.nixlore.dev>
References: <173811@nixpkgs.nixlore.dev> <173811.patch.5d89f3c0fa15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173811#discussion_r878582018
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -222,6 +225,8 @@ in buildFHSUserEnv rec {
>          export TZ="$new_TZ"
>        fi
>      fi
> +
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS

Not needed since https://github.com/NixOS/nixpkgs/pull/161739
