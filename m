From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ekam: init at 2021-09-18
Date: Fri, 15 Oct 2021 17:05:05 +0000
Message-ID: <141064.rc729987570@nixpkgs.nixlore.dev>
In-Reply-To: <141064.rc729479135@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev> <141064.rc729479135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064#discussion_r729987570
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ekam/builder.sh b/pkgs/development/tools/build-managers/ekam/builder.sh
> @@ -0,0 +1,33 @@
> [...]
> +make
> +mkdir $out
> +cp -r bin $out
> +
> +# Remove capnproto tools; there's a separate nix package for that.
> +rm $out/bin/capnp*
> +# Don't distribute ekam-bootstrap, which is not needed outside this build.
> +rm $out/bin/ekam-bootstrap

Put what in the default.nix?  The `rm` statement?  Can you link to an example or explanation?

Or did you mean that I should move the entire `builder.sh` file to be inline in default.nix?
