From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 03 Nov 2021 14:56:02 +0000
Message-ID: <142171.c959336454@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-959336454
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An example on how to override the version directly from `pkgs/top-level/all-packages.nix` (can't link directly to GitHub link since this file is too big to GitHub to render it):
> 
> ```nix
>   libgit2_0_27 = libgit2.overrideAttrs (oldAttrs: rec {
>     version = "0.27.10";
>     src = fetchFromGitHub {
>       owner = "libgit2";
>       repo = "libgit2";
>       rev = "v${version}";
>       sha256 = "09jz2fzv0zl5058s0g1cpnw87a2rgg8wnjwlygi18i2n9nn6m0ad";
>     };
>   });
> ```

I've changed it to your suggestion, adding picom-next overrided with the next branch. Another way could be using the vNext tag rather than current committs, but I don't see the benefit in that
