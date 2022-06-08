From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Wed, 08 Jun 2022 19:01:41 +0000
Message-ID: <175998.rc892758064@nixpkgs.nixlore.dev>
In-Reply-To: <175998.rc888573074@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev> <175998.rc888573074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#discussion_r892758064
X-GitHub-Login: Mindavi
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

Yeah, kinda depends on which application needs to use this and how they do it.
