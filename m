From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver on darwin: patch library loading, run more tests
Date: Wed, 24 Aug 2022 22:04:26 +0000
Message-ID: <188194.rc954337740@nixpkgs.nixlore.dev>
In-Reply-To: <188194.patch.6ffee2b5d0e1@nixpkgs.nixlore.dev>
References: <188194@nixpkgs.nixlore.dev> <188194.patch.6ffee2b5d0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188194#discussion_r954337740
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postPatch = ''
    # Path fixups for the NixOS service.
    patch meson.build <<EOF
```
Side note: I am not really happy that we inline patch files.
