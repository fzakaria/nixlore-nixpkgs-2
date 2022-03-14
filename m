From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.52 -> 2.4.53
Date: Mon, 14 Mar 2022 12:13:38 +0000
Message-ID: <164102.rc825881851@nixpkgs.nixlore.dev>
In-Reply-To: <164102.rc825856876@nixpkgs.nixlore.dev>
References: <164102@nixpkgs.nixlore.dev> <164102.rc825856876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164102#discussion_r825881851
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

The `which` command is missing while trying to determine the pcre2-config location when setting it via [`--with-pcre`](https://github.com/apache/httpd/blob/2.4.53/configure.in#L215-L225). 

Adding `which` to the inputs and setting `--with-prce` to `${pcre2.dev}/bin/pcre2-config` fixes the build without the workaround.

```
...
apache-httpd> checking for gcc option to accept ISO C99... none needed
apache-httpd> /nix/store/3vygpb5d5n7gq5f7k30zvpv2sgnw5r1v-pcre2-10.39-dev/bin/pcre2-config
apache-httpd> checking for -pcre2-config... no
apache-httpd> checking for -pcre-config... no
apache-httpd> checking for pcre2-config... no
apache-httpd> checking for pcre-config... no
apache-httpd> configure: Using external PCRE library from /nix/store/3vygpb5d5n7gq5f7k30zvpv2sgnw5r1v-pcre2-10.39-dev/bin/pcre2-config
apache-httpd>   setting PCRE_INCLUDES to "-I/nix/store/3vygpb5d5n7gq5f7k30zvpv2sgnw5r1v-pcre2-10.39-dev/include"
apache-httpd>   setting PCRE_LIBS to "-L/nix/store/4vxdmr77q3kzf223vzyxbr82mj82203y-pcre2-10.39/lib -lpcre2-8"
apache-httpd> configure:
apache-httpd> configure: Configuring Apache httpd...
...
```
