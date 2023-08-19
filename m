From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mommy: init at 1.2.3
Date: Sat, 19 Aug 2023 01:35:19 +0000
Message-ID: <250034.rc1298984912@nixpkgs.nixlore.dev>
In-Reply-To: <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
References: <250034@nixpkgs.nixlore.dev> <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250034#discussion_r1298984912
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    # 💜 mommy follows the XDG base directory specification now~
> +    (fetchpatch {
> +      url = "https://github.com/FWDekker/mommy/commit/71806bc0ace2822ac32dc8dd5bb0b0881d849982.patch";
> +      hash = "sha256-Znq3VOgYI7a13Fqyz9nevtrvn7S5Jb2uBc78D0BG8rY=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper shellspec ];

Is shellspec only required for tests? It should probably be `nativeCheckInputs` if so. Otherwise this looks good to me!
