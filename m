From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Tue, 18 Jul 2023 14:15:46 +0000
Message-ID: <244159.c1640313552@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1640313552
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Quickfix
> While I'm waiting for a released fix on nixpkgs, how can I circumvent this? Easiest way seems to downgrade go version used to compile various docker binaries, but docker's https://github.com/nixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/default.nix can't accept overrides as various packages are built in a `let...in`.
> 
> Is there an easy way to revert commit [e5a213c](https://github.com/NixOS/nixpkgs/commit/e5a213cdcef7cebd8c2e2e07767fc943370dfbb5) in nixpkgs? Or is there any easy way to fix this?

You can also pin nixpkgs to a working commit.

> I find it very strange that I'm the first one reporting this issue, as #242949 has been merged on the 12th.
> Also I don't get why I already have it on my production system while [nixpk.gs indicates it is not in production yet](https://nixpk.gs/pr-tracker.html?pr=242949)

That is tracking the master -> nixos-unstable path. The commit was backported to 23.05. It went through the staging branches first, that's why it took some time to show up in the stable branches. That's why it took so long to show up in production after the initial commit.
