From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Thu, 01 Jun 2023 21:48:58 +0000
Message-ID: <235454.rc1213717846@nixpkgs.nixlore.dev>
In-Reply-To: <235454.r1456359261@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.r1456359261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1213717846
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/default.nix b/pkgs/development/tools/analysis/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-DVERA_LUA=OFF"
> +    "-DVERA_USE_SYSTEM_BOOST=ON"
> +    "-DPANDOC=OFF"
> +  ];
> +
> +  meta = {
> +    description = "A programmable tool for verification, analysis and transformation of C++ source code";
> +    license = with lib.licenses; [ boost ];

Every package requires a maintainer, and a platform.

```suggestion
    license = with lib.licenses; [ boost ];
    mainProgram = "vera++";
    maintainers = with lib.maintainers; [ sigmanificient ];
    platforms = lib.platforms.linux;
```
