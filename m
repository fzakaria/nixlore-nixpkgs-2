From: "jacobfoard" <jacobfoard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bazel_4` incorrect arch set for aarch64-darwin
Date: Mon, 14 Mar 2022 18:05:28 +0000
Message-ID: <151908.c1067129016@nixpkgs.nixlore.dev>
In-Reply-To: <151908@nixpkgs.nixlore.dev>
References: <151908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151908#issuecomment-1067129016
X-GitHub-Login: jacobfoard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe if [this line](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix#L138) was changed from `stdenv.hostPlatform.parsed.cpu.name` to `stdenv.hostPlatform.darwinArch` that would fix it. 

I don't have a super deep understanding of nix, but it looks like that would work regardless of the actual host system based on [these attributes](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/default.nix#L128).
