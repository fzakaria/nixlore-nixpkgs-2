From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:18:00 +0000
Message-ID: <238777.rc1237267596@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237008888@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237008888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237267596
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  strictDeps = true;
> +  mesonBuildType = "release";
> +
> +  postInstall = ''
> +    mkdir -p $out/addon/linux_esdm_es
> +    cp -r ../addon/linux_esdm_es/*.patch $out/addon/linux_esdm_es/

This change causes an error for me when building: `cp: target '/nix/store/pg7p9rcrcz1xzhfkv380z8ch8rlfhxl6-esdm-unstable-2023-06-19/share/linux_esdm_es/': No such file or directory`.
The original line builds correctly.
