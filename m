From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: init at 0.2.0
Date: Mon, 09 Oct 2023 19:48:21 +0000
Message-ID: <257498.rc1350735983@nixpkgs.nixlore.dev>
In-Reply-To: <257498.rc1338323213@nixpkgs.nixlore.dev>
References: <257498@nixpkgs.nixlore.dev> <257498.rc1338323213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257498#discussion_r1350735983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildGo121Module

> I really hope that part is only about migrating existing packages, but it's not. I don't see forcing generic attributes in new packages as a consequence of RFC 140, I'd like to ask @infinisil for clarification.

It's not related to RFC 140 directly. I guess that part of the documentation would be better suited in `pkgs/README.md` instead of `pkgs/by-name/README.md` for now.

But in any case, I definitely think using generic attributes like `buildGoModule` is better than `buildGo121Module`, exactly because of the reason written down in [the linked section](https://github.com/NixOS/nixpkgs/blob/f99e5f03cc0aa231ab5950a15ed02afec45ed51a/pkgs/by-name/README.md#changing-implicit-attribute-defaults): It allows keeping the `.override` interface more stable.

For now it's unfortunate that adjusting these arguments requires editing `all-packages.nix` still, which will inevitably push people to not adding them, so in a way RFC 140 contributes to decreasing the stability of `.override`. I'd like to improve this situation with future efforts.

Still, I value user interface stability more over developer experience, so using generic attributes would be my preference.
