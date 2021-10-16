From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ekam: init at 2021-09-18
Date: Sat, 16 Oct 2021 17:22:31 +0000
Message-ID: <141064.rc730289878@nixpkgs.nixlore.dev>
In-Reply-To: <141064.rc730285715@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev> <141064.rc730285715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064#discussion_r730289878
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    rm $out/bin/capnp*
> +    # Don't distribute ekam-bootstrap, which is not needed outside this build.
> +    rm $out/bin/ekam-bootstrap
> +  '';
> +
> +  meta = with lib; {
> +    description = ''Build system ("make" in reverse)'';
> +    longDescription = ''Ekam ("make" spelled backwards) is a build system which automatically figures out what to build and how to build it purely based on the source code. No separate "makefile" is needed.'';

I expect this precise change will break it, as the `"` in the `description` is then unescaped.  That was why I surrounded that string with `''`.

There are many other packages that use`''` to enclose the description because the symbol `"` appears in it.
