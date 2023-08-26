From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs creates native-lisp directories unconditionally
Date: Sat, 26 Aug 2023 11:17:50 +0000
Message-ID: <247804.c1694268208@nixpkgs.nixlore.dev>
In-Reply-To: <247804@nixpkgs.nixlore.dev>
References: <247804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247804#issuecomment-1694268208
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce it.

I'm sorry, I should have done more testing to isolate the issue. I tested out which of my packages is the culprit and the issue goes away if i remove this from my `init.el`:

```elisp
(use-package ido-completing-read+
  :config
  (ido-ubiquitous-mode))
```

Maybe it has something to do with the `ido-completing-read+` dependency `memoize`? (I am unfortunately not proficient enough with elisp to really be able to figure it out.)
