From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 22:49:22 +0000
Message-ID: <215860.rc1103890017@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103735010@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103735010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103890017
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

> It is mostly equivalent.

This is a non-response. You basically just said No, marked the review as resolved, and merged the pull request 2 hours later. You are not allowing any communication to happen and are disregarding both @aaronArinder's and my reviews.

I am well aware that they are mostly syntactically equivalent. As I said in https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103713674, right now I don't think there is a better alternative to just using `with maintainers;` here. To me, the repeating uses of `lib.maintainers` makes it less readable, harder to extend or edit, and also takes more space for no apparent benefit. You might have better reasoning behind this change, but "mostly equivalent" is not a valid reason to make the change.
