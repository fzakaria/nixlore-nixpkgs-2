From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.trivialBuild: generate autoload file
Date: Fri, 12 May 2023 14:39:18 +0000
Message-ID: <231411.c1545850690@nixpkgs.nixlore.dev>
In-Reply-To: <231411@nixpkgs.nixlore.dev>
References: <231411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231411#issuecomment-1545850690
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can be the case of using some flag, doGenerateAutoloads defaulting to true...

Why?

Generating `name-autoloads.el` file should be done when installing a package according the the elisp [manual][manual].  Installing packages via `package.el` does it, `elpaBuild` does it and `melpaBuild` (which uses `elpaBuild`) also do it.  It should not be conditional.

Let's make it clear:
1. this patch works in almost all cases
2. if it does not work, then there is a bug in other places and this patch becomes a no-op

[manual]: https://www.gnu.org/software/emacs/manual/html_node/elisp/Packaging-Basics.html
