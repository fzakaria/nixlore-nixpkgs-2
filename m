From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Tue, 01 Sep 2020 10:10:21 +0000
Message-ID: <96180.rc481027108@nixpkgs.nixlore.dev>
In-Reply-To: <96180.rc480109882@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.rc480109882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r481027108
X-GitHub-Login: doronbehar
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

> The signed source distributions are available at sequoia-pgp.org/dist. I'd like to switch to those in the long run, and also verify the signatures :)

That would be terrific indeed, but it's kind of hard to get a tarball out of these archives in a Nix expression - it seems we'd need gpg in order to verify the signature which kind of defeats the purpose of creating a new openPGP software (to get rid of gpg).

I'm switching back to `fetchFromGitLab` and hopefully we won't encounter "not a git directory" build _failures_ in the future.
