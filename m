From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.musescore-downloader: use buildNpmPackage
Date: Thu, 24 Aug 2023 00:48:31 +0000
Message-ID: <250250.rc1303671920@nixpkgs.nixlore.dev>
In-Reply-To: <250250.patch.8c9f272219be@nixpkgs.nixlore.dev>
References: <250250@nixpkgs.nixlore.dev> <250250.patch.8c9f272219be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250250#discussion_r1303671920
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/dl-librescore/default.nix b/pkgs/tools/audio/dl-librescore/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      name = "use-upstream-pdfkit.patch";
> +      url = "https://github.com/LibreScore/dl-librescore/commit/e8d9448673fe950df3ed0147be33cd921ed9f9a5.patch";
> +      hash = "sha256-MdSv4d7/1W1owMFRFmB55rsf4tTnPy0+cZNap6HrVFc=";
> +    })
> +  ];
> +
> +  npmDepsHash = "sha256-XJtJGeTviJNTyrmafaP7qxlOBcbMq9gF14IUWetocyM=";
> +

```suggestion

  nativeBuildInputs = [ python3 ] ++ lib.optionals stdenv.isDarwin [ darwin.cctools ];

```

Ah, actually this needs `python3` and `libtool` from `darwin.cctools` for the node-gyp build. Surprisingly it only needs this on aarch64-darwin, but at least `python3` should be included on all platforms if it's doing node-gyp stuff...
