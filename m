From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine{Unstable,Staging}: 6.7 -> 6.9
Date: Fri, 28 May 2021 09:20:02 +0000
Message-ID: <124691.rc641402361@nixpkgs.nixlore.dev>
In-Reply-To: <124691.rc641324047@nixpkgs.nixlore.dev>
References: <124691@nixpkgs.nixlore.dev> <124691.rc641324047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124691#discussion_r641402361
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -80,15 +80,10 @@ in stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/robbert-vdh/yabridge/commit/93df3fa1da6ffcc69a5b384ba04e3da7c5ef23ef.patch";
> -      sha256 = "sha256-//8Dxolqe6n+aFo4yVnnMR9kSq/iEFE0qZPvcIBehvI=";
> -    })
> +    # Fix for wine 6.8+ (remove patch in next release):
> +    # Patch is not directly fetched from upstream, because it causes a conflict in the CHANGELOG.
> +    # This copy has that changes removed.
> +    ./wine-6.8.patch

> Is this feature documented somewhere explicitly or is this something you 'just need to know' / inspect the source for?

I don't think it is. But if you are feeling like it, the right place would be https://github.com/NixOS/nixpkgs/blob/master/doc/builders/fetchers.chapter.md
