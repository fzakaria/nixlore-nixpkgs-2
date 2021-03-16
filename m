From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Tue, 16 Mar 2021 17:00:43 +0000
Message-ID: <111975.rc595367709@nixpkgs.nixlore.dev>
In-Reply-To: <111975.rc595322899@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev> <111975.rc595322899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#discussion_r595367709
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -527,6 +528,14 @@ stdenv.mkDerivation rec {
> [...]
>          --prepend=./bazel_src/scripts/bazel-complete-template.bash
> +
> +    # need to change directory for bazel to find the workspace
> +    cd ./bazel_src
> +    # build execlog tooling
> +    export HOME=$(mktemp -d)
> +    ./output/bazel build  src/tools/execlog:all
> +    ./output/bazel build  src/tools/execlog:parser_deploy.jar

indeed, I thought about removing it but it's such a small build. Your comment lead me to remove it.
