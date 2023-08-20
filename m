From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2tf: reproducible vendor
Date: Sun, 20 Aug 2023 18:13:43 +0000
Message-ID: <246648.rc1299416504@nixpkgs.nixlore.dev>
In-Reply-To: <246648.patch.c34eba07c937@nixpkgs.nixlore.dev>
References: <246648@nixpkgs.nixlore.dev> <246648.patch.c34eba07c937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246648#discussion_r1299416504
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/k2tf/default.nix b/pkgs/development/tools/misc/k2tf/default.nix
> @@ -11,7 +11,16 @@ buildGoModule rec {
> [...]
> +  patches = [
> +    # update dependencies
> +    # https://github.com/sl1pm4t/k2tf/pull/111
> +    (fetchpatch {
> +      url = "https://github.com/sl1pm4t/k2tf/commit/7e7b778eeb80400cb0dadb1cdea4e617b5738147.patch";
> +      hash = "sha256-ZGQUuH7u3aNLml6rvOzOxVwSTlbhZLknXbHKeY4lp00=";
> +    })
> +  ];

kinda annoying that they didn't create a new release tag so I guess this is fine.
