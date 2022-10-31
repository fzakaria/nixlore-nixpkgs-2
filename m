From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: add aarch64-darwin to platforms list
Date: Mon, 31 Oct 2022 20:08:57 +0000
Message-ID: <198827.r1162490462@nixpkgs.nixlore.dev>
In-Reply-To: <198827@nixpkgs.nixlore.dev>
References: <198827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198827#pullrequestreview-1162490462
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe this came up on a previous purescript PR, but my understanding of the situation is:

- In nixpkgs, the top-level `purescript` derivation is not built from source, but we just `patchelf` binaries downloaded from github.
- The only binaries that are provided by the upstream purescript releases are for x86_64-linux and x86_64-darwin.
- The aarch64-darwin machines have some sort of internal emulation layer that allows them to run x86_64-darwin binaries as-is.

The question is what does `platforms` mean semantically in nixpkgs?  Does it represent the platforms of the binaries produced by the derivation?  Or does it represent the platforms that the binaries can run on?

I believe the decision was that it represents the platforms of the binaries produced by the derivation (so the end-user is responsible for setting up their system so that nix knows to allow both `x86_64-darwin` binaries and `aarch64-darwin` binaries).

I'm not very familiar with Darwin, so if you don't think this is how it should be, feel free to ping @-NixOS/darwin to weigh-in on this.
