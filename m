From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fabs: new package
Date: Fri, 10 Mar 2023 00:16:06 +0000
Message-ID: <220370.rc1131788184@nixpkgs.nixlore.dev>
In-Reply-To: <220370.patch.177028285854@nixpkgs.nixlore.dev>
References: <220370@nixpkgs.nixlore.dev> <220370.patch.177028285854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220370#discussion_r1131788184
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kstart/default.nix b/pkgs/tools/security/kstart/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig perl ];
> +
> +  buildInputs = [ libkrb5 keyutils openafs ];
> +
> +  configureFlags = (lib.optional enableSetPAG "--enable-setpag") ++
> +                   [ "--enable-silent-rules" ];

```suggestion
  nativeBuildInputs = [ 
    autoreconfHook 
    perl
    pkg-config
  ];

  buildInputs = [ 
    keyutils 
    libkrb5 
    openafs 
  ];

  configureFlags =   [ 
    "--enable-silent-rules"
  ] 
  ++ (lib.optional enableSetPAG "--enable-setpag");
```
