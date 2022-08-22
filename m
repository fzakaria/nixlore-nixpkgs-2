From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: remove unused null checks
Date: Mon, 22 Aug 2022 09:07:01 +0000
Message-ID: <175406.c1222069561@nixpkgs.nixlore.dev>
In-Reply-To: <175406@nixpkgs.nixlore.dev>
References: <175406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175406#issuecomment-1222069561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this written down somewhere, like in a nixpkgs style guide?

I don't know maybe somewhere. It is in the process of being removed for a longer time since it can easily be missused by simple having a typo and if packages are removed/renamed it will never be noticed. It is only actually required for bootstrapping and some other special cases not for having optional features. ``qt5.callPackage`` being a notable one which has no good solution yet.

Also taking a look at the other cases and already found a well bit rotted usage.

> I see a ton of things in `all-packages.nix` setting packages to `null`, even entirely being configured by checking what's null (`rsyslog`).

There are actually not to many left https://search.nix.gsc.io/?q=%3D%20null&i=nope&files=pkgs%2Ftop-level%2Fall-packages.nix&excludeFiles=&repos=

and packages like rsyslog should be switched to boolean style inputs like systemd is already doing for all options.
