From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Mon, 03 Apr 2023 18:06:29 +0000
Message-ID: <217243.rc1156287558@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.c09aa935a123@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.c09aa935a123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1156287558
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/salve-mundi.nix b/pkgs/applications/misc/hello/salve-mundi.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +    restore-default-greeting = callPackage ./test.nix {
> +      hello = finalAttrs.finalPackage.overrideAttrs (o: {
> +        passthru = o.passthru // {
> +          greeting = null;
> +        };
> +      });
> +    };

What's this for?
