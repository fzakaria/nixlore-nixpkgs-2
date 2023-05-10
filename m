From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyasn1-modules: 0.2.8 -> 0.3.0, python310Packages.pyasn1: 0.4.8 -> 0.5.0
Date: Wed, 10 May 2023 22:00:08 +0000
Message-ID: <227630.c1542866570@nixpkgs.nixlore.dev>
In-Reply-To: <227630@nixpkgs.nixlore.dev>
References: <227630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227630#issuecomment-1542866570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke tests of `python3*Packages.twisted`, and through that hundreds of other builds.
- aarch64-linux log: https://hydra.nixos.org/build/219423199/nixlog/1/tail
- x86_64-linux the same (added later): https://hydra.nixos.org/build/219339923/nixlog/2/tail

Note that we are (and were) in period where "breaking changes" are disallowed.  Though with python packages it's often hard to tell in advance, I suppose.  [GitHub tag](https://github.com/pyasn1/pyasn1/releases/tag/v0.5.0) calls it a "major release", so maybe it's not suitable for 23.05 anymore?  But I guess it might be OK to keep, if _someone_ fixes the regressions quickly, etc.

/cc #231026
