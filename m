From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Mon, 13 Feb 2023 00:35:28 +0000
Message-ID: <215860.rc1103906637@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103735010@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103735010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103906637
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -110,10 +110,14 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = with maintainers; [ joshuafern AndersonTorres ];
> -    platforms = platforms.unix;
> +    changelog = "https://github.com/dosbox-staging/dosbox-staging/releases/tag/v${self.version}";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [
> +      lib.maintainers.joshuafern
> +      lib.maintainers.AndersonTorres
> +    ];

>  The same argument can be used to discredit inherit, or any syntax sugar in any programming language.

The point is precisely that `with` is not syntatic sugar. Indeed, if `with` was syntatic sugar, this discussion would not even start.

Further, the use of `inherit` is one of the suggestions of the ["with is an anti-pattern"](https://nix.dev/anti-patterns/language#with-attrset-expression) reference.
