From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 19:54:38 +0000
Message-ID: <179808.rc912220700@nixpkgs.nixlore.dev>
In-Reply-To: <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912220700
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -16,7 +16,9 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
> -  postInstall = lib.strings.optionalString (openasar != null) ''
> +  postInstall = lib.strings.optionalString withOpenASAR ''
>      cp -f ${openasar} $out/Applications/${desktopName}.app/Contents/Resources/app.asar
>    '';
> +
> +  buildInputs = lib.optionals withOpenASAR [ unzip ];

Unless this is necessary to build Discord itself when `withOpenASAR = true` (that I find highly unlikely, since `withOpenASAR` seems to only copy something to the final output), them this is unnecessary.

The reference to `unzip` in OpenASAR is sufficient.
