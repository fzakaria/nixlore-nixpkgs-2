From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Fri, 11 Aug 2023 21:52:55 +0000
Message-ID: <197478.rc1291803690@nixpkgs.nixlore.dev>
In-Reply-To: <197478.rc1290810174@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.rc1290810174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1291803690
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -1,36 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-oBbGAU99kurEqbzv+PLXnDrvm9lQisYddwRSy//2bVE=";
> +
> +    # Upstream doesn't include the lockfile so we need to add it back
> +    postFetch = ''

Thanks for spelling it out for me in https://github.com/NixOS/nixpkgs/pull/197478#pullrequestreview-1574403652 since I wasn't really sure what you were asking for lol. I've just applied this suggestion.
