From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: add npmWorkspace and npmPruneFlags args
Date: Wed, 28 Jun 2023 01:38:28 +0000
Message-ID: <233804.rc1244559640@nixpkgs.nixlore.dev>
In-Reply-To: <233804.patch.19e48f0da9d6@nixpkgs.nixlore.dev>
References: <233804@nixpkgs.nixlore.dev> <233804.patch.19e48f0da9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233804#discussion_r1244559640
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -22,14 +22,18 @@
> [...]
>    # Flags to pass to `npm run ${npmBuildScript}`.
>  , npmBuildFlags ? [ ]
>    # Flags to pass to `npm pack`.
>  , npmPackFlags ? [ ]
> +  # Flags to pass to `npm prune`.
> +, npmPruneFlags ? npmInstallFlags
> +  # Value for npm `--workspace` flag and directory in which the files to be installed are found.
> +, npmWorkspace ? null

Would you mind adding these arguments to [the documentation](https://github.com/NixOS/nixpkgs/blob/3adc3587e8e8ecbe90153e7ad4e7b3b60b592289/doc/languages-frameworks/javascript.section.md#arguments-javascript-buildnpmpackage-arguments)?

Besides that. LGTM
