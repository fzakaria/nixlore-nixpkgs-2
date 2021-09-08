From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.1.0 -> 4.2.1
Date: Wed, 08 Sep 2021 13:56:07 +0000
Message-ID: <136004.c915262094@nixpkgs.nixlore.dev>
In-Reply-To: <136004@nixpkgs.nixlore.dev>
References: <136004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136004#issuecomment-915262094
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on:
* `x86_64-darwin` all good
* `aarch64-darwin` `//examples/cpp:hello-success_test` fails, however the built bazel version seems to work fine, it's possible the example just isn't compatible with `aarch64-darwin` to begin with, I think this is ok to ignore if nothing comes to mind, if you know how disable them for `aarch64-darwin`

I also saw a warning during the test:
```
DEBUG: /private/tmp/nix-build-bazel-4.2.1.drv-0/_bazel__nixbld1/be75a0ea28bc829c1f56b23f6947b302/external/bazel_toolchains/rules/rbe_repo/version_check.bzl:68:14:
Current running Bazel is ahead of bazel-toolchains repo. Please update your pin to bazel-toolchains repo in your WORKSPACE file.
```
Maybe the examples haven't been updated to be compatible with bazel 4.2.1 yet?
