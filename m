From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix commit hash fetch for version string
Date: Fri, 11 Feb 2022 16:15:36 +0000
Message-ID: <159279.rc804800782@nixpkgs.nixlore.dev>
In-Reply-To: <159279.rc804798869@nixpkgs.nixlore.dev>
References: <159279@nixpkgs.nixlore.dev> <159279.rc804798869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159279#discussion_r804800782
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -13,12 +14,38 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      # since having a .git folder introduces reproducibility issues to the nix
> +      # build, we check the git commit hash after fetching the source and save it
> +      # into a .git_commit file, and then delete the .git folder. then we create a
> +      # fake git command that will just return the contents of this file, which will
> +      # be used when the polkadot build calls `git rev-parse` to fetch the commit
> +      # hash.
> +      fakeGit = writeShellScriptBin "git" ''
> +        if [[ $@ = "rev-parse --short HEAD" ]]; then

Likely here: https://github.com/paritytech/substrate/blob/22ed351d86b3b04ca1df82fb0036c6376bf1fea0/utils/build-script-utils/src/version.rs#L23. It should be simple to make this code just return early if `SUBSTRATE_CLI_IMPL_VERSION` is already set.
