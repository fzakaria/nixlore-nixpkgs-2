From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.52 -> 2.4.53
Date: Mon, 14 Mar 2022 11:41:35 +0000
Message-ID: <164102.rc825856876@nixpkgs.nixlore.dev>
In-Reply-To: <164102.patch.6bf333697510@nixpkgs.nixlore.dev>
References: <164102@nixpkgs.nixlore.dev> <164102.patch.6bf333697510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164102#discussion_r825856876
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -38,11 +38,16 @@ stdenv.mkDerivation rec {
>    # Required for ‘pthread_cancel’.
>    NIX_LDFLAGS = lib.optionalString (!stdenv.isDarwin) "-lgcc_s";
>  
> +  # TODO: the configure script fails to find a working pcre2-config without this
> +  preConfigure = ''
> +    export PATH=${lib.getDev pcre2}/bin:$PATH
> +  '';

This is not ideal and if someone has time to check the upstream changes that resulted in that breakage I'm all for it.
