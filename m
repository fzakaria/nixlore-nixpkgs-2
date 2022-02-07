From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 00:18:31 +0000
Message-ID: <155108.rc800254631@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800254631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +                            scheme-medium
> +                            koma-script
> +                            optional
> +                            framed
> +                            enumitem
> +                            multirow
> +                            preprint; })
> +                      ];

```suggestion
  nativeBuildInputs = [
    autoconf automake gfortran libtool_2
  ] ++ lib.optionals enableDocs [
    (texlive.combine {
      inherit (texlive)
        scheme-medium
        koma-script
        optional
        framed
        enumitem
        multirow
        preprint;
      })
  ];
```
Is there no already build texlive package that is close enough to what we need? If so please use that.
