From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver on darwin: patch library loading, run more tests
Date: Thu, 25 Aug 2022 19:26:23 +0000
Message-ID: <188194.rc955344158@nixpkgs.nixlore.dev>
In-Reply-To: <188194.rc954337740@nixpkgs.nixlore.dev>
References: <188194@nixpkgs.nixlore.dev> <188194.rc954337740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188194#discussion_r955344158
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -26,6 +27,16 @@ unwrapped = stdenv.mkDerivation rec {
> [...]
> +    })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    ./tests1.patch
> +  ];
> +
>    # Path fixups for the NixOS service.
>    postPatch = ''
>      patch meson.build <<EOF

I don't feel strongly about that, for such trivial patches.  Fortunately there's no need to splice nix values in here, contrary to the `ffi.load` below.
