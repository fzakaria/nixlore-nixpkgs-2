From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 15:00:12 +0000
Message-ID: <179808.rc912039215@nixpkgs.nixlore.dev>
In-Reply-To: <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912039215
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -19,4 +19,6 @@ stdenv.mkDerivation {
>    postInstall = lib.strings.optionalString (openasar != null) ''
>      cp -f ${openasar} $out/Applications/${desktopName}.app/Contents/Resources/app.asar
>    '';
> +
> +  buildInputs = lib.optionals (openasar != null) [ unzip ];

Can we change this to `withOpenASAR` instead 🤔 ?

And them in the calling of this derivation, instead of doing [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/discord/default.nix#L65), you can simply inherit the `withOpenASAR` and pass `openasar` as-is (without needing to do the `if`).
