From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 20:52:19 +0000
Message-ID: <192639.rc979056483@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r979056483
X-GitHub-Login: SuperSandro2000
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

homeless-shelter is not really a user but just a none existing directory where HOME points to by default and it should stay none existing. Why do we need to set this? If we need a HOME this should be done like ``export HOME=$(mktemp -d)
