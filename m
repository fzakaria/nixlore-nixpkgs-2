From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux bump default LLVM to 11
Date: Mon, 17 Jan 2022 19:24:10 +0000
Message-ID: <142593.c1014832175@nixpkgs.nixlore.dev>
In-Reply-To: <142593@nixpkgs.nixlore.dev>
References: <142593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142593#issuecomment-1014832175
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so [this is the comparison for the previous evaluation](https://hydra.nixos.org/eval/1737780?compare=1737553).
The only thing that stands out to me is Blender. Which is still failing because of ispc, so I looked for the most recent evaluation where ispc succeeds and started [a new evaluation](https://hydra.nixos.org/eval/1738738?compare=1737785) to make sure.

This confirmed that I did indeed break ispc. Turns out when removing the LLVM 11 specific arguments I removed `stdenv = llvmPackages_11.stdenv` from the arguments for ispc. I was probably thinking about the darwin stdenv too much, which does use LLVM. [The next evaluation should have even fewer failures](https://hydra.nixos.org/eval/1738777?compare=1737785) 🤞.
