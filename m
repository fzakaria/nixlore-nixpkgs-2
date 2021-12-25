From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Sat, 25 Dec 2021 12:56:44 +0000
Message-ID: <151909.c1001014284@nixpkgs.nixlore.dev>
In-Reply-To: <151909@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#issuecomment-1001014284
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> c_toolchain_suite '@local_config_cc//:toolchain' does not contain a toolchain for cpu 'darwin_arm64'

I think that's because of a bug in our `uname`, it's fixed by https://github.com/NixOS/nixpkgs/pull/151484, which has been merged, so maybe you just need to rebase this PR.

There might another bug after that, I'm not sure we have any derivations building with bazel on `aarch64-darwin`.
