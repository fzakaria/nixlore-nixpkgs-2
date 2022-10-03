From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Mon, 03 Oct 2022 12:32:31 +0000
Message-ID: <192639.rc985728826@nixpkgs.nixlore.dev>
In-Reply-To: <192639.rc979056483@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.rc979056483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r985728826
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -50,13 +53,59 @@ let
> [...]
> +            for flag in $NIX_LDFLAGS; do
> +              linkopts+=( "--linkopt=-Wl,$flag" )
> +              host_linkopts+=( "--host_linkopt=-Wl,$flag" )
> +            done
> +          fi
> +
> +          BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
> +          USER=homeless-shelter \

There was a comment explaining this trick but not in every places it was used (I did not write this code, only moved it around).

```
Bazel computes the default value of output_user_root before parsing the flag.
The computation of the default value involves getting the $USER from the environment.
```
Since this is used in two places (and factorizing complicates things a bit) I moved the comment to the end of the file and redirected to it.
