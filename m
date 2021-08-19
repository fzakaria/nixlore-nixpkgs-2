From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colpack: refactor builder and build on darwin
Date: Thu, 19 Aug 2021 19:52:34 +0000
Message-ID: <134390.rc692439297@nixpkgs.nixlore.dev>
In-Reply-To: <134390.rc692425590@nixpkgs.nixlore.dev>
References: <134390@nixpkgs.nixlore.dev> <134390.rc692425590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134390#discussion_r692439297
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/colpack/default.nix b/pkgs/applications/science/math/colpack/default.nix
> @@ -12,20 +12,32 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  postInstall = ''
> +    # Remove libtool archive
> +    rm $out/lib/*.la
> +
> +    # Remove compiled examples (Basic examples get compiled anyway)
> +    rm -rf $out/examples

Fixed in latest force-push.
