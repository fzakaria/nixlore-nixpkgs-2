From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix paths for native compilation
Date: Sat, 26 Sep 2020 05:10:06 +0000
Message-ID: <98673.c699417672@nixpkgs.nixlore.dev>
In-Reply-To: <98673@nixpkgs.nixlore.dev>
References: <98673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98673#issuecomment-699417672
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've compiled emacs-gcc (from current emacs-overlay) with nixpkgs from your branch, running the resulting emacs with `env -i /nix/store/vgzsq6q9yclafh9nhbn38cgwvc0a5d4r-emacs-gcc-20200924.0/bin/emacs -q` (to clear the `$PATH` and to have my init file ignored) under macOS.

The resulting `exec-path` was `("." "/nix/store/vgzsq6q9yclafh9nhbn38cgwvc0a5d4r-emacs-gcc-20200924.0/libexec/emacs/28.0.50/x86_64-apple-darwin19.6.0")`, and `(getenv "PATH")` returned nil, so I'm pretty certain it was in a clean environment.

The resulting emacs could natively-compile a .el file I made, and the resulting .eln file could be loaded.

So, I think your change is good!

Also, agreed re. having that test live in the overlay. I'm not sure how to formulate it, but it would be a really really good thing to have.
