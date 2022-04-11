From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Mon, 11 Apr 2022 22:55:52 +0000
Message-ID: <142772.rc847803299@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r847803299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ]
> +    ++ lib.optional enableCfp "-DBUILD_CFP=ON"
> +    ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
> +    ++ lib.optional enableExamples "-DBUILD_EXAMPLES=ON"
> +    ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
> +    ++ lib.optional enableOpenMP "-DZFP_WITH_OPENMP=ON"
> +    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
> +    ++ ([ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ]);

That should be at the beginning with all the none conditional flags.
