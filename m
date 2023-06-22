From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 22 Jun 2023 08:56:15 +0000
Message-ID: <238777.rc1238222931@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237008888@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237008888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1238222931
X-GitHub-Login: nikstur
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

Sounds like you didn't create the correct directories before. You need to `mkdir -p $out/share/linux_esdm_es`
