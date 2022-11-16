From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Wed, 16 Nov 2022 04:46:06 +0000
Message-ID: <199910.c1316337743@nixpkgs.nixlore.dev>
In-Reply-To: <199910@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#issuecomment-1316337743
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fullSuite` tests pass for me on `x86_64-linux`, both with and without CUDA.

Unfortunately there are segfaults on `aarch64-linux` and an issue deep in the Python machinery on both flavors of Darwin that just causes an error that a C compiler can't be found (or asks to install the Command Line Tools). Both these things are still issues on the currently packaged Numba version, my patches just turn out to make them easier to reveal. I hope those can be fixed in future work as I don't have the availability right now to do it myself and this is not actually a regression.

Should the `fullSuite` just be marked broken on non-`x86_64-linux` (with a source comment)?
