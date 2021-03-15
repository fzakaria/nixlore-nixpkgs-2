From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Mon, 15 Mar 2021 15:53:00 +0000
Message-ID: <111975.rc594459569@nixpkgs.nixlore.dev>
In-Reply-To: <111975.rc594453418@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev> <111975.rc594453418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#discussion_r594459569
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -527,6 +530,15 @@ stdenv.mkDerivation rec {
> [...]
>          --prepend=./bazel_src/scripts/bazel-complete-header.bash \
>          --prepend=./bazel_src/scripts/bazel-complete-template.bash
> +
> +    # need to change directory for bazel to find the workspace
> +    cd ./bazel_src
> +    # build execlog tooling
> +    export HOME=$(mktemp -d)
> +    # --output_base=./cache

indeed my bad
