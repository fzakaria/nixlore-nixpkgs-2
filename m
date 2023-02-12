From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 23:51:22 +0000
Message-ID: <215860.rc1103899072@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103735010@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103735010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103899072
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

> On the other hand, "unreadable" is not applicable to the second example

I never said anything was unreadable, and most things I've said about `builtins.attrValues` still applies. This is still more cumbersome and less readable to me.

> Even the most basic text editors have copy-paste functionality good enough to repeat a couple of words

The same argument can be used to discredit `inherit`, or any syntax sugar in any programming language. Requiring copy-pasting might have a small impact, but it still makes an impact and will make the file just so slightly harder to edit.

> `with` should be treated as legacy

Source needed. Also, this information was not provided when you self-merged this pull request. 

> Arguments of readability are a bit less convincing when this is put into context

As seen in some discussions in https://github.com/NixOS/rfcs/pull/110, using `with` over a large scope of code is seen by an antipattern to a lot of people, but this is barely an issue at such a small scope. To me, the benefits of using `with` here far outweighs the drawbacks or "legacy" as you said, that this syntax might have.
