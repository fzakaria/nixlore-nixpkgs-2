From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Sat, 06 Aug 2022 04:07:26 +0000
Message-ID: <184395.c1207141764@nixpkgs.nixlore.dev>
In-Reply-To: <184395@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1207141764
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a red herring, it's strange that it's not available on the bazel mirror, but it will get it from github: https://github.com/bazelbuild/rules_cc/commit/081771d4a0e9d7d3aa0eed2ef389fa4700dfb23e.

The error is:
```
ERROR: /private/tmp/nix-build-bazel-build-jaxlib-0.3.0-deps.tar.gz.drv-0/output/external/local_config_cc/BUILD:48:19: in cc_toolchain_suite rule @local_config_cc//:toolchain: cc_toolchain_suite '@local_config_cc//:toolchain' does not contain a toolchain for cpu 'darwin_arm64'
```

Are you sure you checked out the latest commit? That's what the patch file is supposed to fix.
