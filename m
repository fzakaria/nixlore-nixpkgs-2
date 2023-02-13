From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Mon, 13 Feb 2023 01:42:41 +0000
Message-ID: <215860.rc1103924589@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103735010@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103735010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103924589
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

> The point is that `with` and `inherit` are not analogous

I never said they are. You were making an argument against `with` that could be easily applicable to `inherit` which is why I made the comparison.

> A true syntatic sugar - as proposed by https://github.com/NixOS/rfcs/pull/110 - is way better than rely on text editor functionalities.

This is what I have been saying.

> The same can't be said about `with`, because albeit `with` is used as syntatic sugar in practice, it truly is not.

Again, I never said `with` is a syntactic sugar, and I have been saying that https://github.com/NixOS/rfcs/pull/110 is a better fit for this job.

---

Instead of trying to debate against things I never said, please address the issues I have pointed out:

- Explain and provided sources on why `with` at a small scope like this should be treated as legacy
- Repeating `lib.maintainers` here objectively makes things harder to edit, and I personally find it less readable. Why do the benefits outweigh these drawbacks, or why would you make the change if you think the benefits don't outweigh the drawbacks?
