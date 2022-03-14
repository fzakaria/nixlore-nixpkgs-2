From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.52 -> 2.4.53
Date: Mon, 14 Mar 2022 12:16:25 +0000
Message-ID: <164102.rc825884017@nixpkgs.nixlore.dev>
In-Reply-To: <164102.rc825856876@nixpkgs.nixlore.dev>
References: <164102@nixpkgs.nixlore.dev> <164102.rc825856876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164102#discussion_r825884017
X-GitHub-Login: jojosch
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

In 2.4.52 the [check](https://github.com/apache/httpd/blob/2.4.52/configure.in#L215-L223) worked without `which` and appended `/bin/pcre-config`to the `--with-pcre` path.
