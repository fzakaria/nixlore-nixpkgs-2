From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Mon, 13 Feb 2023 01:17:35 +0000
Message-ID: <215860.rc1103917377@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103735010@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103735010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103917377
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

> I did not say `with` is syntactic sugar. I said `inherit` is, and what you said as an argument against `with` can also be used against `inherit` and other syntactic sugars.

The point is that `with` and `inherit` are not analogous, therefore your reductio fails to convince.

A true syntatic sugar - as proposed by https://github.com/NixOS/rfcs/pull/110 - is way better than rely on text editor functionalities. I would never in my perfect capacities argue against syntatic sugar for "text editor shenanigans".

The same can't be said about `with`, because albeit `with` is used as syntatic sugar in practice, it truly is not.

> Just to be clear, I think `inherit` is good, and that's my argument against you using `copy-paste` to discredit `with`.

Just to be clear, I think `with` is worse than "text editor shenanigans", and in turn "text editor shenanigans" are worse than syntatic sugar.
