From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Tue, 21 Jun 2022 22:43:25 +0000
Message-ID: <178507.rc903128254@nixpkgs.nixlore.dev>
In-Reply-To: <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r903128254
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -95,6 +95,12 @@ stdenv.mkDerivation rec {
> [...]
>  
>      ln -s "${desktopItem}/share/applications" $out/share/
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = lib.strings.optionalString (openasar != null) ''
> +    cp -f ${openasar}/app.asar $out/opt/${binaryName}/resources/app.asar

I did try using a link, but the app would fail silently. A little debugging and I discovered that it used the `.asar` location for searching other discord's files.
