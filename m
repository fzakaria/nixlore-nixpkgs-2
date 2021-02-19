From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Fri, 19 Feb 2021 18:52:26 +0000
Message-ID: <113592.c782271468@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-782271468
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled in this patch and the libgccjit10 one, and I'm back to the problem with the dot character not triggering `company-complete` in `lsp-completion` mode *unless* I re-evaluate `lsp-completion.el`. 

Edit 0: I'm digging into this as it's a ridiculously niche bug.
Edit 1: The problem is in [`lsp-completion--looking-back-trigger-characterp`](https://github.com/emacs-lsp/lsp-mode/blob/master/lsp-completion.el#L158). The native compiled version of that function is not working properly. I can put point after a period, then evaluate `(lsp-completion--looking-back-trigger-characterp '("." ":"))` and it returns `nil`. If I evaluate the body of the `defun` in the mini-buffer, it works properly.
