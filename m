From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Tue, 16 Mar 2021 12:41:54 +0000
Message-ID: <111975.rc595131534@nixpkgs.nixlore.dev>
In-Reply-To: <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev> <111975.patch.0b9f90ef5f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#discussion_r595131534
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -550,7 +550,7 @@ stdenv.mkDerivation rec {
>      mkdir $out/share
>      cp ./bazel_src/bazel-bin/src/tools/execlog/parser_deploy.jar $out/share/parser_deploy.jar
>      mv ./bazel_src/output/bazel $out/bin/bazel-${version}-${system}-${arch}
> -    cat <<EOF > $out/bin/execlog
> +    cat <<EOF > $out/bin/bazel-execlog
>      #!${runtimeShell} -e
>      ${runJdk}/bin/java -jar $out/share/parser_deploy.jar \$@
>      EOF

you also have to change the name in the chmod call
