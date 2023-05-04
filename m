From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: drop leaveDotGit to not break checksums
Date: Thu, 04 May 2023 17:39:05 +0000
Message-ID: <229926.rc1185318480@nixpkgs.nixlore.dev>
In-Reply-To: <229926.rc1185260960@nixpkgs.nixlore.dev>
References: <229926@nixpkgs.nixlore.dev> <229926.rc1185260960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229926#discussion_r1185318480
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -22,11 +22,13 @@ buildDotnetModule rec {
> [...]
>      hash = "sha256-w5MqFIPTCAqQjdsWdscNnH2KNwUOp5SPFesyprXUvNE=";
> -    # Required to obtain HEAD's Git commit hash
> -    leaveDotGit = true;
> +    # The git commit is read during the build:
> +    # https://github.com/actions/runner/blob/22d1938ac420a4cb9e3255e47a91c2e43c38db29/src/dir.proj#L5
> +    # But leaveDotGit actually breaks source hashes and should not be used,
> +    # github-runner still reports the correct version after all
> +    leaveDotGit = false;

Agree.

Also, you broke `eval` with that.
The way `fetchFromGitHub` uses either `fetchzip` or `fetchgit` depending on whether `leaveDotGit`, `deepClone` or `fetchSubmodules` is set, expects `leaveDotGit` to be set to `true` or _unset_.
`leaveDotGit = false` does not work.

If you don't want to do the `leaveDotGit = true;` + `postFetch` thing @wegank suggested, please remove `leaveDotGit = false` entirely.
