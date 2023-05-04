From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafx2: 2.4.2035 -> 2.8.3091
Date: Thu, 04 May 2023 14:14:52 +0000
Message-ID: <226785.rc1185084460@nixpkgs.nixlore.dev>
In-Reply-To: <226785.patch.744463beff04@nixpkgs.nixlore.dev>
References: <226785@nixpkgs.nixlore.dev> <226785.patch.744463beff04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226785#discussion_r1185084460
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
> @@ -1,29 +1,42 @@
> [...]
> +    libpng
> +    libtiff
> +    lua5
> +    zlib
> +  ];
> +
> +  makeFlags = [ "-C src" ];
> +  installFlags = [ "-C src" "DESTDIR=$(out)" "PREFIX=" ];

Is this correct? `DESTDIR` is useful only for targz-unpackers, whereas nixpkgs explicitly installs under `PREFIX=$(out)`:

```suggestion
  installFlags = [ "-C src" "PREFIX=$(out)" ];
```
