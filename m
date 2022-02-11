From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix commit hash fetch for version string
Date: Fri, 11 Feb 2022 16:13:19 +0000
Message-ID: <159279.rc804798869@nixpkgs.nixlore.dev>
In-Reply-To: <159279.patch.cf4e6208c1e7@nixpkgs.nixlore.dev>
References: <159279@nixpkgs.nixlore.dev> <159279.patch.cf4e6208c1e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159279#discussion_r804798869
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

Do you know where this is set? I think it would be much cleaner and more maintainable to submit an upstream patch to read the version from an environment variable (if this isn't already available). This will be useful for multiple consumers.
