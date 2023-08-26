From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs creates native-lisp directories unconditionally
Date: Sat, 26 Aug 2023 07:05:42 +0000
Message-ID: <247804.c1694205124@nixpkgs.nixlore.dev>
In-Reply-To: <247804@nixpkgs.nixlore.dev>
References: <247804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247804#issuecomment-1694205124
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, the value of native-comp-eln-load-path is ("/tmp/init-dir/eln-cache/" "/nix/store/hash-emacs-29.1-rc1/lib/emacs/29.1/native-lisp/"), which indicates another bug: adding NIX_PROFILES to native-comp-eln-load-path in [site-start.el](https://github.com/NixOS/nixpkgs/blob/8a390e0210770ca386ed49a251a13b9e52776b79/pkgs/applications/editors/emacs/site-start.el#L39-L46) does not take effect.

The bug I mention only happens in Emacs 29.

I can reproduce your issue in Emacs 28.

https://github.com/NixOS/nixpkgs/pull/251529 fixes this issue.
