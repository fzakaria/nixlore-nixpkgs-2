From: "iitsdani" <iitsdani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat: add aspect-cli 5.5.4 derivation
Date: Mon, 28 Aug 2023 07:14:51 +0000
Message-ID: <251557.c1695157569@nixpkgs.nixlore.dev>
In-Reply-To: <251557@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557#issuecomment-1695157569
X-GitHub-Login: iitsdani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 are you testing this in a Linux/NixOS environment? It may be similar to the issue with `bazelisk` ([source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/bazelisk/default.nix#L22-L24))

If that's the case, we can restrict the platforms to `(x86-64|aarch64)_darwin` and I can figure out the Linux stuff later.

> On another note, it seems like the project expects the command to be named `aspect`. Are you sure it's supposed to be named `bazel`?

The idea of this tool is to serve as a replacement for `bazel`. Maybe what I can do is:
1. Copy the `$src` to `bin/aspect` in `installPhase`,
2. Symlink `bin/bazel` to `bin/aspect`,
that way both `aspect` and `bazel are available in the PATH.

Wdyt?
