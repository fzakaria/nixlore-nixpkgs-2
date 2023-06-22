From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 22 Jun 2023 13:17:26 +0000
Message-ID: <238777.rc1238516034@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237008888@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237008888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1238516034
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

Yes that was the problem. Thank you!
I have changed the line as suggested (commit: https://github.com/NixOS/nixpkgs/pull/238777/commits/793074a168f6ea03f37433898e5d60b488976a26).
