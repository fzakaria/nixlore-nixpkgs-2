From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: init at 1.51c
Date: Thu, 22 Oct 2020 10:26:28 +0000
Message-ID: <100485.rc510051523@nixpkgs.nixlore.dev>
In-Reply-To: <100485@nixpkgs.nixlore.dev>
References: <100485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100485#discussion_r510051523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/iortcw/bare.nix b/pkgs/games/iortcw/bare.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-I${SDL2.dev}/include/SDL2"
> +    "-I${opusfile}/include/opus"
> +  ];
> +  NIX_CFLAGS_LINK = [ "-lSDL2" ];
> +
> +  postInstall = ''
> +    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`
> +    do

```suggestion
    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`; do
```
