From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Mon, 16 Jun 2025 09:09:37 +0000
Message-ID: <144811.c2975708841@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-2975708841
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In terms of stemming the tide of potential issues, especially since the bug in the systemd-boot menu builder isn't fixed, should we have `nixos-rebuild-ng` sanity check the symlink it gets back from nix before altering the system profile? Maybe check for the existence of bootspec-required files? At least then people just get a transient error saying "try getting your cwd out of the nix store", rather than a persistent bomb in their system profile history.

TBH if this is caused by https://github.com/NixOS/nixpkgs/pull/375493 I think it is better to just revert it. It is better to have slightly different behavior between `nixos-rebuild repl` and `nixos-rebuild switch` than having this broken behavior happening.

But I need to test it first.
