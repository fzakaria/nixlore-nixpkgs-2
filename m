From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Mon, 31 Aug 2020 12:54:11 +0000
Message-ID: <96180.rc480109882@nixpkgs.nixlore.dev>
In-Reply-To: <96180.patch.7179b10f142a@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.patch.7179b10f142a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r480109882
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

Oddly, the string `git grep` that is substituted here has not been in the Makefile since sequoia 0.11.0. I'd guess the problem this line solved is not there anymore?

The package from this PR builds (on my machine) even without `leaveDotGit = true;`. Are there circumstances where it's needed?
