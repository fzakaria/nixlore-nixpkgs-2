From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Wed, 01 Nov 2023 21:36:08 +0000
Message-ID: <253179.rc1379357464@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1379357464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    bzip2
> +    cereal_1_3_2
> +    tbb_2021_8
> +    libgff
> +    libstaden-read
> +  ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
> +
> +  nativeBuildInputs = [ cmake boost pkg-config bash curl jemalloc ];

```suggestion
    libstaden-read
    jemalloc
    boost
    curl
  ] ++ lib.optionals stdenv.isDarwin [ libiconv ];

  nativeBuildInputs = [ cmake pkg-config ];

  strictDeps = true;
```
