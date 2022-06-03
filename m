From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Fri, 03 Jun 2022 03:01:37 +0000
Message-ID: <175998.rc888572966@nixpkgs.nixlore.dev>
In-Reply-To: <175998.patch.56651dbdda39@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev> <175998.patch.56651dbdda39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#discussion_r888572966
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -61,7 +62,11 @@ stdenv.mkDerivation rec {
>      libgudev
>    ];
>  
> -  mesonFlags = [ "-Dgtk_doc=true" "-Dman=true" ];
> +  mesonFlags = [
> +    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> +    "-Dman=true"
> +    "-Dintrospection=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"

Is there an issue/PR tracking what it would take for us to be able to remove this conditional? Can that link be added as TODO, so it's clear how we can later remove the conditional?
