From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Sat, 14 Aug 2021 02:33:31 +0000
Message-ID: <133542.rc688851077@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688076712@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688076712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688851077
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor_agent/default.nix b/pkgs/development/python-modules/trezor_agent/default.nix
> @@ -10,7 +10,7 @@
>  , semver
>  , setuptools
>  , wheel
> -, pinentry
> +, pinentry-gtk2

> No need for scope creep.

Right, the PR has a benefit of not making `ncurses-gtk` not depend on all dependencies of all other backends. The changes to a couple of minor packages are a distraction: it would have not caused any questions to just leave them to use `{ pinentry = pinentry-ncurses; }` as `${pinentry}/bin/pinentry` was already a symlink to pinentry-ncurses.
