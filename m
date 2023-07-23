From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkg: 0.4.0 -> 0.4.1
Date: Sun, 23 Jul 2023 22:03:14 +0000
Message-ID: <244634.rc1271564456@nixpkgs.nixlore.dev>
In-Reply-To: <244634.patch.2e1db341fc61@nixpkgs.nixlore.dev>
References: <244634@nixpkgs.nixlore.dev> <244634.patch.2e1db341fc61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244634#discussion_r1271564456
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apkg/default.nix b/pkgs/tools/package-management/apkg/default.nix
> @@ -4,47 +4,38 @@
> [...]
>      jinja2           # templating
>      packaging        # version parsing
>      requests         # HTTP for humans™
> -    setuptools       # required by minver
>      toml             # config files
> +
> +    hatchling
>    ];

`hatchling` should be in `nativeBuildInputs` since it's only required at build time
```suggestion
  ];
  
  nativeBuildInputs = with python3Packages; [ hatchling ];
```
