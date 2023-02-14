From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Tue, 14 Feb 2023 01:10:12 +0000
Message-ID: <215860.rc1105185772@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103735010@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103735010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1105185772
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

> Explain and provided sources

[The source was already provided](https://nix.dev/anti-patterns/language#with-attrset-expression). However it will not convince you.

> Instead of trying to debate against things I never said

You bring the stupid comparison with syntatic sugar to begin with.

> on why with at a small scope like this should be treated as legacy

My argument was not about "allow it at small scopes"; it is precisely about allowing it _nowhere_.

> Why do the benefits outweigh these drawbacks

They don't. 

After all, this anti-pattern is more readable than any of its alternatives. 

And if the readability will be pushed as more important than getting rid of anti-patterns, the answer is immediate.

[The future](https://github.com/NixOS/rfcs/pull/110) [will be bright](https://static.wikia.nocookie.net/chainsaw-man/images/0/02/Future_Devil_anime.png), I suppose.
