From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] idevicerestore: Add darwin build support.
Date: Wed, 02 Dec 2020 19:31:59 +0000
Message-ID: <105722.rc534428246@nixpkgs.nixlore.dev>
In-Reply-To: <105722.patch.7319dc20c941@nixpkgs.nixlore.dev>
References: <105722@nixpkgs.nixlore.dev> <105722.patch.7319dc20c941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105722#discussion_r534428246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idevicerestore/default.nix b/pkgs/tools/misc/idevicerestore/default.nix
> @@ -31,7 +32,8 @@ stdenv.mkDerivation rec {
>      # Not listing other dependencies specified in
>      # https://github.com/libimobiledevice/idevicerestore/blob/8a882038b2b1e022fbd19eaf8bea51006a373c06/README#L20
>      # because they are inherited `libimobiledevice`.
> -  ];
> +  ]
> +  ++ stdenv.lib.optionals stdenv.isDarwin [ IOKit ];

```suggestion
  ] ++ stdenv.lib.optionals stdenv.isDarwin [ IOKit ];
```
