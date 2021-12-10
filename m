From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ccache` from `pkgs.pkgsCross.gnu32` fails tests on a x86-64 host
Date: Fri, 10 Dec 2021 00:41:04 +0000
Message-ID: <149880.c990455592@nixpkgs.nixlore.dev>
In-Reply-To: <149880@nixpkgs.nixlore.dev>
References: <149880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149880#issuecomment-990455592
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any problems building `nix-build -A pkgsCross.gnu32.ccache`, the tests are disabled in a cross compilation build. Are you doing anything extra to enable them?

It seems like the failure can be fixed by replacing `binutils.bintools` with `buildPackages.binutils.bintools`, but I'm not sure how you've enabled the tests, so I can't verify if it works.
