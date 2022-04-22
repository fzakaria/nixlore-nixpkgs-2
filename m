From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: add 'wrapGAppsHook' to fix FileChooser error (see also: https://github.com/NixOS/nixpkgs/issues/111368)
Date: Fri, 22 Apr 2022 13:46:15 +0000
Message-ID: <140470.c1106532559@nixpkgs.nixlore.dev>
In-Reply-To: <140470@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470#issuecomment-1106532559
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Double wrapping is a problem because Linux does not support passing setting `argv[0]` when `exec`ing a script. That means `argv[0]` will contain `.program-wrapped`, which will likely get used in `--help` at best, and prevent the program from finding its resources at worst.

Ah, ok. Quite a few (~ 10) programs in nixpkgs do this, though. Since this seems like a popular thing to do, and they all do it wrong, allegedly, maybe there should be a standard "double wrapper" `wrapQtAndGAppsHook` containing both wrapping args.
