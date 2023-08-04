From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: 5.44 -> 5.45
Date: Fri, 04 Aug 2023 16:13:00 +0000
Message-ID: <247040.rc1284610000@nixpkgs.nixlore.dev>
In-Reply-To: <247040.rc1284503430@nixpkgs.nixlore.dev>
References: <247040@nixpkgs.nixlore.dev> <247040.rc1284503430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247040#discussion_r1284610000
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -7,31 +7,24 @@
> [...]
> -      hash = "sha256-fUzRQAlLWczBmR5iA1Gk66mHjP40MJcMdgCtm2+u1SQ=";
> -    })
> +    # Upstream patch to fix 32-bit tests.
> +    # WIll be included in 5.46+ releases.
> +    ./32-bit-time_t.patch
>    ];
>  
> +  outputs = [ "out" "dev" "man" ];

Not a new change I'm afraid. It's a bit confusing diff due to me plugging `patches` in a slightly different place. Reordered to make it more obvious.
