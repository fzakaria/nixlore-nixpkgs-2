From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: generating compile_commands.json using cc-wrapper
Date: Mon, 10 Oct 2022 16:40:37 +0000
Message-ID: <192694.c1273572995@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694#issuecomment-1273572995
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I have put each sentence in the docs on a new line, which hopefully will make discussing easier. 

I totally agree that currently, I am not doing a fantastic job explaining. I think the main issue is that there are two orthogonal things happening here, and I am conflating them.

1. Adding `post-wrapper-hook.sh` into the compiler wrapper. This allows users to inject their own code into the wrapper. 
2. mini-compile-commands, which is an example application of the `post-wrapper-hook.sh`. Generating correct `compile_commands.json` files is currently a little difficult on nixos because of the compiler wrappers. The standard tool people use, [bear](https://github.com/rizsotto/Bear), struggles to distinguish between the wrapped and unwrapped compiler invocations. Fortunately, given a programmable wrapper, it is very easy to generate a correct `compile_commands.json`, hence this PR!

I 100% agree that nix documentation is one of its weak spots, and am committed to getting the documentation right in this case! I'll start accumulating commits until we have this resolved so that we don't lose comments. Will squish down at the end.
