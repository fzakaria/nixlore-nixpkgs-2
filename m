From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Tue, 16 Mar 2021 16:13:31 +0000
Message-ID: <111975.rc595322899@nixpkgs.nixlore.dev>
In-Reply-To: <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev> <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#discussion_r595322899
X-GitHub-Login: avdv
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

Technically, you only need to build the `src/tools/execlog:parser_deploy.jar` target. But should not hurt if you keep the first command.
