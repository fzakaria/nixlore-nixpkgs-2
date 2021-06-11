From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Fri, 11 Jun 2021 20:32:52 +0000
Message-ID: <126248.c859896534@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-859896534
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This requires no change to make-wrapper.

...unless the wrapped script is itself a wrapper script!

I am running into this problem because Thunar happens to be wrapped twice (once by [`wrapGAppsHook`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L46) and then by [`thunar/wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/cedcf2565c6b982d703d67455199b09a3d905d86/pkgs/desktops/xfce/core/thunar/wrapper.nix#L11-L12)), which causes its argv0 to be set to `.thunar-wrapped_` (and that breaks my window manager rules).

If we kept the proposed change *and* changed the bottom line of `wrapProgram` to something like
```sh
makeWrapper "$hidden" "$prog" --argv0 '${__NIX_ARGV0-$0}' "${@:2}"
```
it would at least fix this issue.
