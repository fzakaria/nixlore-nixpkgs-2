From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mommy: init at 1.2.3
Date: Fri, 18 Aug 2023 21:36:44 +0000
Message-ID: <250034.rc1298881468@nixpkgs.nixlore.dev>
In-Reply-To: <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
References: <250034@nixpkgs.nixlore.dev> <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250034#discussion_r1298881468
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-LT21MJg2rF84o2rWKguEP4UUOOu27nNGls95sBYgICw=";
> +  };
> +
> +  patches = [
> +    ./0001-mommy-finds-your-config-with-an-environment-variable.patch
> +  ];

Use `fetchpatch` instead since the patch is available online

- https://github.com/FWDekker/mommy/commit/d5785521fe2ce9ec832dbfe20abc483545b1df97.patch
- https://github.com/FWDekker/mommy/commit/71806bc0ace2822ac32dc8dd5bb0b0881d849982.patch
- https://nixos.org/manual/nixpkgs/stable/#sec-patches

If you plan to delete the fork later, you could simplify the `.patch` so it only has the diff part
