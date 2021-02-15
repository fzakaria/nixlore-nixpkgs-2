From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontfor: init at 0.3.1
Date: Mon, 15 Feb 2021 11:01:55 +0000
Message-ID: <113143.rc576110148@nixpkgs.nixlore.dev>
In-Reply-To: <113143.patch.3fe50c407d2e@nixpkgs.nixlore.dev>
References: <113143@nixpkgs.nixlore.dev> <113143.patch.3fe50c407d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113143#discussion_r576110148
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontfor/default.nix b/pkgs/tools/misc/fontfor/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    expat
> +    freetype
> +  ];

Upstream is [mentioning](https://github.com/7sDream/fontfor#dependencies) [`fontconfig`](https://search.nixos.org/packages?channel=unstable&show=fontconfig&query=fontconfig) as a requirement.

Not sure if that's the cause for the runtime warnings:

```bash
...ew/pr-113143]$ ./results/fontfor/bin/fontfor U+05d0
Fontconfig warning: line 5: unknown element "description"
Fontconfig error: line 5: invalid attribute 'domain'
Fontconfig warning: "/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
[...]
```
