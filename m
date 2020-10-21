From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bazel_git and protobuf-java packages
Date: Wed, 21 Oct 2020 23:15:08 +0000
Message-ID: <101292.rc509788240@nixpkgs.nixlore.dev>
In-Reply-To: <101292.patch.68416f9df3f3@nixpkgs.nixlore.dev>
References: <101292@nixpkgs.nixlore.dev> <101292.patch.68416f9df3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101292#discussion_r509788240
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_git/default.nix
> @@ -0,0 +1,624 @@
> [...]
> +    # What we build from git isn't exactly a release version.
> +    # So let's produce label similar but not in identical format.
> +    # Note that our .bazelversion is 3.9999 as determined by
> +    # bazel executable name.
> +    local version="$(grep -m 1 '## Release' bazel_src/CHANGELOG.md \
> +                       | sed -E 's|.*Release (.*) \(.*\)|\1|')"
> +    export EMBED_LABEL="${version} ~=$version (@${commit})"
> +    ${customBash}/bin/bash ./bazel_src/compile.sh

also fails in sandbox
```
Building Bazel from scratch......
Building Bazel with Bazel.
...
ERROR: no such package '@bazel_toolchains//rules': java.io.IOException: Error downloading [https://mirror.bazel.build/github.com/bazelbuild/bazel-toolchains/releases/download/3.1.0/bazel-toolchains-3.1.0.tar.gz, https://github.com/bazelbuild/bazel-toolchains/releases/download/3.1.0/bazel-toolchains-3.1.0.tar.gz] to /build/bazel_AFAZt0Fc/out/external/bazel_toolchains/temp4351923723686256938/bazel-toolchains-3.1.0.tar.gz: Unknown host: github.com
```
probably 2nd phase doesn't use our distdir bazelrc setting because bazel-toolchains-3.1.0.tar.gz is present in src-deps.json
