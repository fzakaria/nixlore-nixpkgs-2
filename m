From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rawtherapee: upgrade from version 5.8 to 5.9
Date: Thu, 09 Feb 2023 16:01:36 +0000
Message-ID: <215516.rc1101691405@nixpkgs.nixlore.dev>
In-Reply-To: <215516.patch.cfbf30d39ed0@nixpkgs.nixlore.dev>
References: <215516@nixpkgs.nixlore.dev> <215516.patch.cfbf30d39ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215516#discussion_r1101691405
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
> @@ -4,20 +4,19 @@
> [...]
> +    sha256 = "kdctfjss/DHEcaSDPXcmT20wXTwkI8moRX/i/5wT5Hg=";
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
>  
> -  # This patch is upstream; remove it in 5.9.
> -  patches = [ ./fix-6324.patch ]
> +  patches = []

```suggestion
  # Disable upstream-enforced bundling on macOS.
  patches = lib.optionals stdenv.isDarwin [
    ./do-not-bundle.patch
  ];
```
