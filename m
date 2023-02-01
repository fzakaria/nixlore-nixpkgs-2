From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rawtherapee: 5.8 -> 5.9
Date: Wed, 01 Feb 2023 19:38:36 +0000
Message-ID: <214033.rc1093655184@nixpkgs.nixlore.dev>
In-Reply-To: <214033.patch.0aefa7402a38@nixpkgs.nixlore.dev>
References: <214033@nixpkgs.nixlore.dev> <214033.patch.0aefa7402a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214033#discussion_r1093655184
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
> @@ -4,22 +4,20 @@
> [...]
>  
>    nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
>  
> -  # This patch is upstream; remove it in 5.9.
> -  patches = [ ./fix-6324.patch ]
>    # Disable upstream-enforced bundling on macOS.
> -  ++ lib.optionals stdenv.isDarwin [ ./do-not-bundle.patch ];
> +  patches = lib.optionals stdenv.isDarwin [ ./do-not-bundle.patch ];

```suggestion
  patches = [ ./do-not-bundle.patch ];
```
