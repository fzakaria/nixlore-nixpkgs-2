From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build in clang stdenv
Date: Mon, 13 Feb 2023 08:15:48 +0000
Message-ID: <216047.c1427520187@nixpkgs.nixlore.dev>
In-Reply-To: <216047@nixpkgs.nixlore.dev>
References: <216047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216047#issuecomment-1427520187
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that the example does not set up any toolchain explicitly, so it's going to use Bazel's builtin autodetecting cc toolchain.
You can look through the files under `$(bazel info output_base)/external/local_config_cc` to inspect the generated configuration. You can find the corresponding files from the Bazel distribution [here](https://github.com/bazelbuild/bazel/blob/master/tools/cpp/cc_configure.bzl).

In rules_nixpkgs we found that a clang based cc-toolchain requires additional compiler and linker flags to work with Bazel. You can find that configuration [here](https://github.com/tweag/rules_nixpkgs/blob/04a2b58ca0c03010799ac7e0faca2f21e385d7a2/toolchains/cc/cc.nix#L35-L36).
