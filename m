From: "myguidingstar" <myguidingstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Mon, 02 May 2022 12:46:38 +0000
Message-ID: <168954.c1114806352@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1114806352
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy this is a great idea indeed. However, my emacs is no longer able to run as a daemon after this change -- `emacs --daemon --debug-init` process seems to get stuck forever without any error.

I can confirm the new wrapper's "preload autoloads" caused the emacs daemon problem because after changing the last line of generated `emacs` from:
```
exec /nix/store/.../bin/emacs -l cl-loads -l nix-generated-autoload "$@"
```
to
```
exec /nix/store/.../bin/emacs -l cl-loads "$@"
```
the daemon works like before.

I believe it's some elisp package's autoload is the root cause, however that'll be hard to change and there are so many of them.

I guess we should make `nix-generated-autoload` optional. What do you think? @nagy
