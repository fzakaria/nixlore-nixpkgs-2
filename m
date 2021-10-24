From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Sun, 24 Oct 2021 23:23:41 +0000
Message-ID: <142772.rc735186117@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r735186117
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ]
> +    ++ lib.optional enableCfp "-DBUILD_CFP=ON"
> +    ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
> +    ++ lib.optional enableExamples "-DBUILD_EXAMPLES=ON"
> +    ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
> +    ++ lib.optional enableOpenMp "-DZFP_WITH_OPENMP=ON"
> +    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
> +    ++ (if enableUtilities then [ "-DBUILD_UTILITIES=ON" ] else [ "-DBUILD_UTILITIES=OFF" ]);

A better factoring:

```suggestion
    ++ [ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else  "OFF"}" ]);
```
