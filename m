From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: unstable-2022-10-03 -> 0.1.0
Date: Sun, 06 Aug 2023 09:54:31 +0000
Message-ID: <246779.rc1285186462@nixpkgs.nixlore.dev>
In-Reply-To: <246779.patch.7674ec8676fb@nixpkgs.nixlore.dev>
References: <246779@nixpkgs.nixlore.dev> <246779.patch.7674ec8676fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246779#discussion_r1285186462
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -2,62 +2,67 @@
> [...]
> -    zlib
> -  ] ++ lib.optional withLingeling lingeling;
> +  ];
> +
> +  # I guess these should go in the outputs of the respective packages...
> +  cadical-pc = writeTextDir "cadical.pc" ''
> +    Name: cadical
> +    Version: 1.5.3

```suggestion
    Version: ${cadical.version}
```

same for other package config files
