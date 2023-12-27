From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Wed, 27 Dec 2023 04:04:33 +0000
Message-ID: <254801.c1869927757@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1869927757
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been collaborating with @artemist and I am pleased to say that we've succeeded at putting together a pure, cross-compiled bootstrap and are now working on a NixOS-like full-system configuration for FreeBSD.

This PR is done from my end, though there are some unanswered questions:

- which versions of the freebsd kernel/base should we support? I have parameterized it so we can support arbitrary ones, but I worry about the maintenance overhead.
- as a similar question, do we actually need to put the major version number in the target triple? There seem to be conflicting opinions across the open source ecosystem - rust, for example, only publishes for x86_64-unknown-freebsd, but clang disambiguates. I've heard it suggested on matrix that nixpkgs shouldn't, but I've been yelled at by other open source projects for even suggesting that they should publish binaries for such an unstable ABI. The official freebsd guidance seems to be that the ABI is stable only within a major version, and old ABIs will be supported in newer kernels ([ref](https://forums.freebsd.org/threads/what-is-meant-by-abi.86224/)), which I think suggests that we have the choice of either picking a minimum supported freebsd version and compiling against that, or that we can support as many as we want.
- Where does the maintenance burden lie? I'm happy to help, as I'll be dogfooding, but I won't always have cycles.

I'll work on getting the patches to nix upstreamed. Other than that, all the review comments have been addressed.
