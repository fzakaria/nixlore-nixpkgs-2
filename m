From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Mon, 17 Oct 2022 17:52:49 +0000
Message-ID: <195744.c1281245434@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1281245434
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case I'd test patching out that code that sets a custom path and removing `XKB_CONTEXT_NO_DEFAULT_INCLUDES` and seeing if it starts doing the right thing.

sounds reasonable, but also out of scope for this PR, so I think we can still merge this and try to fix this issue in a follow up if there are no objections. Patching should be simple enough but building webengine takes quite some time unfortunately.

**edit**
I wonder if maybe this compile flag in qt5-base has an equivalent in qt6-base. Perhaps that is the issue:
https://github.com/NixOS/nixpkgs/blob/814dbe2a4f33e46bf76e57347b885766ed0c38a1/pkgs/development/libraries/qt-5/modules/qtbase.nix#L321
