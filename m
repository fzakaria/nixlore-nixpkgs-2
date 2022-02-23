From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: allow cross-compilation
Date: Wed, 23 Feb 2022 05:32:20 +0000
Message-ID: <161176.rc812570781@nixpkgs.nixlore.dev>
In-Reply-To: <161176.rc812505117@nixpkgs.nixlore.dev>
References: <161176@nixpkgs.nixlore.dev> <161176.rc812505117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161176#discussion_r812570781
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ libbsd ];
>  
> +  preBuild = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    substituteInPlace Makefile --replace 'shell pkg-config' 'shell ${stdenv.hostPlatform.config}-pkg-config'
> +  '';
> +

> make the changes locally

Okay, is there a better way to do this than painstakingly manually transcribing what I see in the web browser?  Like having github hand me a diff?  Doing it manually is really error-prone, especially for whitespace/formatting suggestions.

Thanks for the screenshots.  I had floating-bar-elements turned off.
