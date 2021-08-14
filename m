From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Sat, 14 Aug 2021 14:10:47 +0000
Message-ID: <133542.rc688935084@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688076712@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688076712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688935084
X-GitHub-Login: fpletz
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

Right, I think we should just default to `pinentry-curses` for now and let the respective package maintainer decide what to do. My main issue here was that GUI based programs are normally not launched from a terminal, so the ncurses interface cannot be displayed and entering passphrases might not work if the application does not handle the failing pinentry gracefully. That's why using one of the GUI variants is a good idea for UX since they fall back to ncurses gracefully if not launched from within a graphical environment.

Ideally, applications using pinentry would just take the `pinentry` binary from `$PATH` which could contain the appropriate flavor for the user's environment or make it configurable like gpg & gpg-agent do.
