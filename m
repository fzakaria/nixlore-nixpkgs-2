From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Sat, 03 Apr 2021 09:25:31 +0000
Message-ID: <118000.c812839800@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-812839800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri 02 Apr 2021, Samuel Ainsworth wrote:
> 
> Yes, there were a number of tests disabled in 1.5 (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/julia/1.5.nix#L47-L56). I was able to remove all those hacks in 1.6, so now it just runs the default, unmodified test suite AFAICT.

When I build both this PR and the current v1.5.4 expression with tests enabled they both have test failures. Note that you need to enable them using these two lines [1] (`doCheck` needs to be enabled explicitly) or you will only build Julia and never run any tests.

Given the complexity of a programming language like Julia with a large standard library and a rich set of dependencies it is very easy for build issues to slip past to the end-user if you do not enable the full test suite. We can of course disable tests if we are absolutely certain the failures are due to things like Nix sand boxing or flaky tests that we have confirmation from Julia upstream that they can be disabled.

[1]: https://github.com/NixOS/nixpkgs/blob/3ab6e84b79abc45855e666fff33078189b4960c3/pkgs/development/compilers/julia/1.0.nix#L174-L175
