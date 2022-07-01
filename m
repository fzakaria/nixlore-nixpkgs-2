From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 19:52:50 +0000
Message-ID: <179808.rc912220001@nixpkgs.nixlore.dev>
In-Reply-To: <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912220001
X-GitHub-Login: SuperSandro2000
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

that should probably be nativeBuildInputs
