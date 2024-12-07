From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Sat, 07 Dec 2024 16:41:23 +0000
Message-ID: <231537.c2525240292@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-2525240292
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu See https://github.com/NixOS/nixpkgs/pull/240348#issuecomment-2378024906. I think using `tryEval` to replace the existing check is probably the best option at the moment.

Edit: You just need to make sure your `tryEval` actually forces what fails: e.g. `builtins.tryEval pkgs.shellcheck-minimal.outPath`.
