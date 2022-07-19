From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-rom-manager: init at 2.3.40
Date: Tue, 19 Jul 2022 04:01:30 +0000
Message-ID: <182036.rc924037595@nixpkgs.nixlore.dev>
In-Reply-To: <182036@nixpkgs.nixlore.dev>
References: <182036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182036#discussion_r924037595
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam-rom-manager/default.nix b/pkgs/games/steam-rom-manager/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  name = "${pname}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/SteamGridDB/steam-rom-manager/releases/download/v${version}/Steam-ROM-Manager-${version}.AppImage";
> +    sha256 = "sha256-qm7F1/+3iVtsxSAptbhiI5sEHR0B9vo7AdEPy1/PANU=";
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit name src; };

This could be made local to the command:

```
extraInstallCommands = let
  appimageContents = appimageTools.extract { inherit name src; };
  in ''
    ...
  '';
```
