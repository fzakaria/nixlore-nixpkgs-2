From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobodeluxe: fix game being stuck in the pause state
Date: Sun, 23 Apr 2023 19:28:33 +0000
Message-ID: <226299.rc1174631731@nixpkgs.nixlore.dev>
In-Reply-To: <226299.rc1174590947@nixpkgs.nixlore.dev>
References: <226299@nixpkgs.nixlore.dev> <226299.rc1174590947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226299#discussion_r1174631731
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kobodeluxe/default.nix b/pkgs/games/kobodeluxe/default.nix
> @@ -9,14 +9,31 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://sources.debian.org/data/main/k/${pname}/${version}-10/debian/patches/04_enemies-pipe-decl.patch";
> +      sha256 = "sha256-myMhB7+7y6EeD+xIfeHTbJPLrulyQmzpTxuNX1azpSY=";
> +    })
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/k/${pname}/${version}-10/debian/patches/ignore-appinputfocus.patch";
> +      sha256 = "sha256-RTLeF2hvQJ4F9+dJvTL25VXD1RFrJsmcDsZSIYOhYYo=";
> +    })
> +  ];

Always comments in code.

PR/commit comments are nice for communicating why something was done in a certain way but those are not accessible to people reading the code.

When this package gets refactored by somone later, they shouldn't need to dig up this PR to know wheher the patches are still necessary.
