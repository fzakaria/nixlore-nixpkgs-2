From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Mon, 13 Feb 2023 00:40:14 +0000
Message-ID: <215860.rc1103907595@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103735010@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103735010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103907595
X-GitHub-Login: figsoda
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

> The point is precisely that with is not syntatic sugar

I did not say `with` is syntactic sugar. I said `inherit` is, and what you said as an argument against `with` can also be used against `inherit` and other syntactic sugars.

> Further, the use of inherit is one of the suggestions of the ["with is an anti-pattern"](https://nix.dev/anti-patterns/language#with-attrset-expression) reference.

Just to be clear, I think `inherit` is good, and that's my argument against you using `copy-paste` to discredit `with`.
