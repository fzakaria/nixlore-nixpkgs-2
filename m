From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Thu, 07 Jan 2021 18:05:13 +0000
Message-ID: <104010.c756283170@nixpkgs.nixlore.dev>
In-Reply-To: <104010@nixpkgs.nixlore.dev>
References: <104010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010#issuecomment-756283170
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A protip for future readers:
> If you want to use Nix as your only emacs package manager I recommend setting `(setq comp-deferred-compilation nil)` to avoid native compilation kicking in at runtime.

There's a caveat to this which might be worth mentioning. The files you get in ~/.emacs.d/eln-cache if you don't do this really weren't native-compiled by Nix, so you will not get speedups for such files if you disable deferred compilation (which is a valid choice if you don't want to deal with ~/.emacs.d/eln-cache clutter). The most common cause for this (after #107777 is merged, at least) is if a dependency is missing from the Lisp package's Nix derivation, or if a native package such as mu does not native-compile its elisp files. Such cases are rare, and in my case (which includes mu4e) deferred compilation at first startup takes less than 10 seconds.
