From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Tue, 16 Mar 2021 08:37:06 +0000
Message-ID: <111975.rc594958124@nixpkgs.nixlore.dev>
In-Reply-To: <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev> <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#discussion_r594958124
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -537,7 +546,15 @@ stdenv.mkDerivation rec {
>      # The binary _must_ exist with this naming if your project contains a .bazelversion
>      # file.
>      cp ./bazel_src/scripts/packages/bazel.sh $out/bin/bazel
> +
> +    mkdir $out/share
> +    cp ./bazel_src/bazel-bin/src/tools/execlog/parser_deploy.jar $out/share/parser_deploy.jar
>      mv ./bazel_src/output/bazel $out/bin/bazel-${version}-${system}-${arch}
> +    cat <<EOF > $out/bin/execlog

I am not really happy with the name. If you install bazel in your profile, you will get a `execlog` program in your PATH... I'd really prefer `bazel-execlog` or something.
