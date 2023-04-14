From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce a bazel-wrapper
Date: Fri, 14 Apr 2023 05:31:43 +0000
Message-ID: <226049.c1507945357@nixpkgs.nixlore.dev>
In-Reply-To: <226049@nixpkgs.nixlore.dev>
References: <226049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226049#issuecomment-1507945357
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP commit that implements the setup I described: https://github.com/eomii/rules_ll/pull/83

Essentially this builds a container image and uses the `rbe_configs_gen` tool to generate remote execution compatible toolchains. It does this in a way that where every tool is mapped to `/nix/store` paths which are the same in both the container and in the local nix installation.

Switching back and forth between a regular build and `--config=rbe_local` which uses the container as remote executor appears to fully reuse the bazel buildcache.

This uses a currently very unelegant pseudo-bazel-wrapper to aggregate the toolchains and Bazel. This could be made more flexible to be compatible with arbitrary toolchain configs/stdenvs.
