From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Mon, 17 Oct 2022 10:30:19 +0000
Message-ID: <192639.c1280641899@nixpkgs.nixlore.dev>
In-Reply-To: <192639@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#issuecomment-1280641899
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been doing some testing and I don't think the `--javabase` option should be moved to the `buildBazelPackage` rule.

The java toolchain is now needed because of the test-runner, but the toolchain we chose and the way we chose it may differ depending on the project and the version of Bazel (the `--javabase` option is deprecated starting from Bazel 5).

For instance, instead of specifying `javabase`, it also works to add `openjdk8` to the `nativeBuildInput` attribute of `buildBazelPackage`, and in some cases the toolchain will already be specified in the upstream project.


If we want to have a default java toolchain for tests, I think it could be added to the bazel derivation itself, so we can pick up the java installation used to run bazel. A way to to this would be to add the `runJdk` to the PATH in the wrapper around bazel ([here](https://github.com/NixOS/nixpkgs/blob/8ff7b290e6dd47d7ed24c6d156ba60fc3c83f100/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix#L600) for bazel_4). A drawback is that it would make things less explicit but it may be ok as it would just be a default.

However if we do this I think it can be in another PR.
