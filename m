From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 1.7.3 -> 2.0.2
Date: Thu, 08 Sep 2022 19:36:27 +0000
Message-ID: <190144.rc966352505@nixpkgs.nixlore.dev>
In-Reply-To: <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
References: <190144@nixpkgs.nixlore.dev> <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190144#discussion_r966352505
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/hevm-update-deps.patch b/pkgs/development/haskell-modules/patches/hevm-update-deps.patch
> @@ -0,0 +1,129 @@
> [...]
> +   c-sources:
> +     ethjet/tinykeccak.c, ethjet/ethjet.c
> +   cxx-sources:
> +@@ -88,7 +92,7 @@ library
> +     transformers                      >= 0.5.6 && < 0.6,
> +     tree-view                         >= 0.5 && < 0.6,
> +     abstract-par                      >= 0.3.3 && < 0.4,
> +-    aeson                             >= 1.5.6 && < 1.6,

4. Instead of patching these out, you could get away with just using `doJailbreak`.  That should require less maintenance in the long-run (but be slightly harder to debug when it ends up no longer working).
