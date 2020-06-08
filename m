From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-qt: init at 6.4.3.2
Date: Mon, 08 Jun 2020 06:48:39 +0000
Message-ID: <89395.rc436487033@nixpkgs.nixlore.dev>
In-Reply-To: <89395.rc436220955@nixpkgs.nixlore.dev>
References: <89395@nixpkgs.nixlore.dev> <89395.rc436220955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89395#discussion_r436487033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -57,8 +60,9 @@ in (stdenv.mkDerivation rec {
>  
>    # For some reason librdf_redland sometimes refers to rasqal.h instead
>    # of rasqal/rasqal.h
> -  NIX_CFLAGS_COMPILE = "-I${librdf_rasqal}/include/rasqal"
> -    + stdenv.lib.optionalString stdenv.isx86_64 " -mno-fma";
> +  NIX_CFLAGS_COMPILE = [

Reasoning here: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609435309
