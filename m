From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 08:19:16 +0000
Message-ID: <245670.rc1285538160@nixpkgs.nixlore.dev>
In-Reply-To: <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285538160
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +      tokenize-rt
> +      tomli
> +    ]
> +    ++ builtins.attrValues passthru.optional-dependencies;
> +
> +  postPatch = ''
> +    # Force using the Ruff executable rather than the Python package
> +    sed --in-place --expression='s/if shell:/if shell or main_command == "ruff":/' nbqa/__main__.py

For maintainability, we should use substituteInPlace unless we have a reason not to.
