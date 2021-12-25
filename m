From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Sat, 25 Dec 2021 03:32:22 +0000
Message-ID: <151909.c1000967394@nixpkgs.nixlore.dev>
In-Reply-To: <151909@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#issuecomment-1000967394
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this PR might make it easier to add support for aarch64-darwin, so I poked around a little for fun. Ran into an error however:
```
ERROR: /private/tmp/nix-build-bazel-build-jaxlib-0.1.75-deps.tar.gz.drv-0/output/external/local_config_cc/BUILD:48:19: in cc_toolchain_suite rule @local_config_cc//:toolchain: cc_toolchain_suite '@local_config_cc//:toolchain' does not contain a toolchain for cpu 'darwin_arm64'
Analyzing: target //build:build_wheel (33 packages loaded, 80 targets configur\
ed)
ERROR: Analysis of target '//build:build_wheel' failed; build aborted: Analysis of target '@local_config_cc//:toolchain' failed
```
Full logs here: https://gist.github.com/samuela/2cb1b5832f81289c1e9f1ba2aa5e38ff.

Not a blocker in terms of getting this merged, but at the risk of getting off track I'd be curious if anyone has any ideas...

cc @NixOS/darwin-maintainers
