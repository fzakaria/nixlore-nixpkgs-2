From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Tue, 01 Sep 2020 11:36:05 +0000
Message-ID: <96180.rc481071475@nixpkgs.nixlore.dev>
In-Reply-To: <96180.rc480109882@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.rc480109882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r481071475
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -54,27 +70,24 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # Sometimes, tests fail on CI (ofborg) & hydra without this
> +  CARGO_TEST_ARGS = "--exclude sequoia-store";
>  
> +  # Without this, the examples won't build
>    postPatch = ''
> -    # otherwise, the check fails because we delete the `.git` in the unpack phase
> -    substituteInPlace openpgp-ffi/Makefile \
> -      --replace 'git grep' 'grep -R'

That's true. Now I'm *really* confused about the `not a git repository` line. It definitely didn't show up when I ran `make -Copenpgp-ffi build-release` from the source distribution.
