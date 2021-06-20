From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: 0b976c3 -> 4159c47f
Date: Sun, 20 Jun 2021 19:53:23 +0000
Message-ID: <127506.rc654981183@nixpkgs.nixlore.dev>
In-Reply-To: <127506.patch.b726f3ba962a@nixpkgs.nixlore.dev>
References: <127506@nixpkgs.nixlore.dev> <127506.patch.b726f3ba962a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127506#discussion_r654981183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -91,10 +83,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      xorg.libXext
> +      xorg.libXrandr
> +      xorg.libXi
> +    ];
> +  in
> +    ''
> +      wrapProgram $out/bin/neovide \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath deps}

```suggestion
  postFixup = ''
      wrapProgram $out/bin/neovide \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd xorg.libXcursor xorg.libXext xorg.libXrandr xorg.libXi ]}
```
