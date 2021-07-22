From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Thu, 22 Jul 2021 11:41:15 +0000
Message-ID: <130166.rc674720043@nixpkgs.nixlore.dev>
In-Reply-To: <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev> <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#discussion_r674720043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/bsnes-hd/default.nix b/pkgs/misc/emulators/bsnes-hd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
> +    # be set to $out, so this will result in the .app ending up in the
> +    # Applications directory in the current nix profile.
> +    ./macos-copy-app-to-prefix.patch
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ]
> +  ++ optionals stdenv.isDarwin [ libicns ];

```suggestion
  nativeBuildInputs = [ pkg-config ]
    ++ lib.optionals stdenv.isDarwin [ libicns ];
```
