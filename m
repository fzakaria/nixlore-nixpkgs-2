From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.1 -> 3.1.2
Date: Sun, 27 Aug 2023 21:02:24 +0000
Message-ID: <251796.rc1306722269@nixpkgs.nixlore.dev>
In-Reply-To: <251796.rc1306692006@nixpkgs.nixlore.dev>
References: <251796@nixpkgs.nixlore.dev> <251796.rc1306692006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251796#discussion_r1306722269
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -68,12 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "Audit Library";
>      changelog = "https://github.com/linux-audit/audit-userspace/releases/tag/v${finalAttrs.version}";
> -    license = lib.licenses.gpl2Plus;
> -    maintainers = with lib.maintainers; [ AndersonTorres ];
> -    platforms = lib.platforms.linux;
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.linux;

Yeah, its very much an anti-pattern. But inside of places like `meta` its one of the few places i find it okay.

Ultimately, this refactor should either be done in another commit, or not at all, since the `meta` does not see any damage being one way or the other.
