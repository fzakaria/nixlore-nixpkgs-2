From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.7.0 -> 10.7.1
Date: Sun, 21 Feb 2021 19:39:41 +0000
Message-ID: <113808.rc579854836@nixpkgs.nixlore.dev>
In-Reply-To: <113808.patch.312bc73b22db@nixpkgs.nixlore.dev>
References: <113808@nixpkgs.nixlore.dev> <113808.patch.312bc73b22db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113808#discussion_r579854836
X-GitHub-Login: veprbl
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

I'm not sure you are supposed to need to call this manually.
