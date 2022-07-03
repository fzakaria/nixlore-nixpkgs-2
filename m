From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: Put autoloads behind optional flag
Date: Sun, 03 Jul 2022 13:10:11 +0000
Message-ID: <171393.c1173083385@nixpkgs.nixlore.dev>
In-Reply-To: <171393@nixpkgs.nixlore.dev>
References: <171393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171393#issuecomment-1173083385
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have attempted to fix the underlying issue, with the hope that we can get rid of that flag and close this PR. I attempted to build a wrapper with more and more packages from `emacs.pkgs` and I saw more and more errors, meaning that not all packages are able to being autoloaded. However, when wrapping the generated `(load ...)` calls with `ignore-errors` everything worked fine.

My code for this is here:
Commit: https://github.com/nagy/nixpkgs/commit/f854fccb2d2905c8a6bd952739f82e079f52f0c1
Branch: https://github.com/nagy/nixpkgs/tree/emacs-ignore-autoload-errors

@myguidingstar could you verify that this fix would solve the issue for you? If so, then we can close this PR here and I can make another one for that fix.
