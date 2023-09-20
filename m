From: "DolceTriade" <DolceTriade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel doesn't include diff
Date: Wed, 20 Sep 2023 22:52:39 +0000
Message-ID: <249846.c1728525343@nixpkgs.nixlore.dev>
In-Reply-To: <249846@nixpkgs.nixlore.dev>
References: <249846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249846#issuecomment-1728525343
X-GitHub-Login: DolceTriade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I found this workaround to this https://github.com/DolceTriade/blade/blob/main/nix/bazel/env.nix:

Essentially instead of using `--incompatible_strict_action_env`, which hardcodes `$PATH`, we specify our own `--action_env=PATH=/nix/store/pathtobuildenv`.

We accomplish this using a shell hook https://github.com/DolceTriade/blade/blob/main/flake.nix#L57 and loading the generated file in the .bazelrc: https://github.com/DolceTriade/blade/blob/main/.bazelrc#L7

It's more flexible than modifying this every time.

One thing to note is that Bazel has a bug around setting environments in actions and some actions hard code the PATH to /usr/bin (rules_go for example), and in those instances, it will fail to find the proper binaries. You can work around this there as well if you use rules_nixpkgs, by adding these deps to your go toolchain.
