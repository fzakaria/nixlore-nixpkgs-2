From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages depending on qt5, use qt514 while all-packages.nix defaults to qt515, causing incompatibilities.
Date: Wed, 07 Oct 2020 10:57:24 +0000
Message-ID: <99937.c704858535@nixpkgs.nixlore.dev>
In-Reply-To: <99937@nixpkgs.nixlore.dev>
References: <99937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99937#issuecomment-704858535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the references. To summarize, this explains the situation:

https://github.com/NixOS/nixpkgs/blob/626ce32e9fd52b8b73e499d29363e610be55c91e/pkgs/top-level/all-packages.nix#L10165-L10171

But why do that? This is not inline with `all-packages.nix` which defaults to 5.15. I suspect that more packages are affected and we don't know it yet. I also understand now how your picard PR fixes the issue.

I think we should remove that override, and override every python package to use libsForQt514 only if needed.
