From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.7.0 -> 10.7.1
Date: Mon, 22 Feb 2021 17:25:56 +0000
Message-ID: <113808.rc580438063@nixpkgs.nixlore.dev>
In-Reply-To: <113808.rc579854836@nixpkgs.nixlore.dev>
References: <113808@nixpkgs.nixlore.dev> <113808.rc579854836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113808#discussion_r580438063
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -101,6 +108,8 @@ stdenv.mkDerivation rec {
>    postFixup = ''
>      # Don't try to export invalid environment variables.
>      sed -i 's/export G4\([A-Z]*\)DATA/#export G4\1DATA/' "$out"/bin/geant4.sh
> +  '' + lib.optionalString enableQT ''
> +    wrapQtAppsHook

It breaks without it.  I am not sure why, but this was what was suggested on the discord.
