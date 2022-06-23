From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Thu, 23 Jun 2022 01:43:04 +0000
Message-ID: <178557.rc904445183@nixpkgs.nixlore.dev>
In-Reply-To: <178557.r1016233657@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev> <178557.r1016233657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#discussion_r904445183
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/src.nix b/pkgs/applications/misc/koreader/src.nix
> @@ -0,0 +1,243 @@
> [...]
> +      --replace \
> +        ${vendored.sdcv.url} \
> +        '${"$"}{CMAKE_BINARY_DIR}/../git_checkout/sdcv'
> +    ''
> +  ;
> +
> +  postPatch =
> +    # For projects fetched by tag reference, koreader expects to find

I would suggest two things:
1. 80-char limit
2. put the comment before the phase - in other words, move `postPatch` after the comment.
