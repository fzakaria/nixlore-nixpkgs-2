From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest_xdist breaks tests for bash-completion on armv7l
Date: Sat, 11 Jul 2020 09:10:41 +0000
Message-ID: <91706.c657020718@nixpkgs.nixlore.dev>
In-Reply-To: <91706@nixpkgs.nixlore.dev>
References: <91706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91706#issuecomment-657020718
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more testing, this time on an x86_64 machine. It's an Intel NUC with an i3-7100U. This is a 2 core/4 thread processor.

While the tests usually pass on an unloaded machine, even watching a Youtube video in Chrome at the same time made them fail for me. I also tried with `stress -c 16` to simulate a heavily loaded system. With the tests running in parallel they failed more than half the time out of a few runs I did, but having them run serially I couldn't get them to fail at all.

I'm sending a pull request to revert the cell that made the tests parallel since I'm a pretty firm believer that flaky tests are worse than no tests.
