From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 00:34:33 +0000
Message-ID: <153364.rc777767748@nixpkgs.nixlore.dev>
In-Reply-To: <153364.rc777765743@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev> <153364.rc777765743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#discussion_r777767748
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -1,91 +1,83 @@
> [...]
> -
> -    stripVersion = name: file:
> -      let
> -        match = ''<Reference Include="${name}([ ,][^"]*)?"'';
> -        replace = ''<Reference Include="${name}"'';
> -      in
> -      "sed -i -re 's/${match}/${replace}/g' ${file}\n";
> +  # https://github.com/PintaProject/Pinta/blob/master/xdg/pinta.desktop.in

Sadly we are completely skipping the `autoreconf` system here, and the package was previously like this already.

I can try to call `intltool` directly here, but I don't want to convert this PR to use `stdenv.mkDerivation` (since this will bring a whole lot of other issues with the fact that this is a .NET package).
