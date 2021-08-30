From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Mon, 30 Aug 2021 11:39:32 +0000
Message-ID: <136095.rc698413441@nixpkgs.nixlore.dev>
In-Reply-To: <136095.rc698405289@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.rc698405289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r698413441
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
> @@ -22,7 +30,13 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  configureFlags = [ "--x-includes=${libX11.dev}/include" "--x-libraries=${libX11.out}/lib" "--enable-examples=no" ];
> +  configureFlags = [
> +    (lib.strings.enableFeature stdenv.hostPlatform.isLinux "platform")
> +    "--enable-examples=no"
> +  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    "--x-includes=${libX11.dev}/include"
> +    "--x-libraries=${libX11.out}/lib"

fixed.
