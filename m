From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 21:45:31 +0000
Message-ID: <179808.rc912263672@nixpkgs.nixlore.dev>
In-Reply-To: <179808.rc912218758@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.rc912218758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912263672
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -101,10 +101,12 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  postInstall = lib.strings.optionalString (openasar != null) ''
> +  postInstall = lib.strings.optionalString withOpenASAR ''
>      cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
>    '';
>  
> +  buildInputs = lib.optionals withOpenASAR [ unzip ];

I checked without this line, and unzip is being added to "the closure" of the discord package, which is the right place for it (it's needed in runtime).
