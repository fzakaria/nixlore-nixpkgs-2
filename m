From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: drop leaveDotGit to not break checksums
Date: Thu, 04 May 2023 19:21:51 +0000
Message-ID: <229926.rc1185424786@nixpkgs.nixlore.dev>
In-Reply-To: <229926.rc1185260960@nixpkgs.nixlore.dev>
References: <229926@nixpkgs.nixlore.dev> <229926.rc1185260960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229926#discussion_r1185424786
X-GitHub-Login: Mic92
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

I see. It still seems to be the issue though that it assumes the source is in a git repo because some tests fail otherwise.
