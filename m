From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Mon, 15 Feb 2021 18:37:42 +0000
Message-ID: <109370.c779392378@nixpkgs.nixlore.dev>
In-Reply-To: <109370@nixpkgs.nixlore.dev>
References: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370#issuecomment-779392378
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running this patch for a while, but just determined that it was causing me some trouble. The actual issue I was experiencing was that `company-complete` wasn't working specifically on dot characters with lsp-mode as the completion backend with Rust code and `rust-analyzer` as the LSP server. Completion worked in other situations, and could be made to work again by using `(setq load-no-native t)`, but no completions were offered with a dot (or colon) character. I eventually found that if I ran `eval-buffer` on `lsp-completion.el`, then completion on the dot character would work again without needing to explicitly disable loading of native code.

There were no errors or warnings obviously pointing to missing `require`s when compiling `lsp-mode`, but in staring at all the implicated code I noticed that `lsp-mode.el` itself has a few top-level `advice-add` forms. This reminded me of pulling in this patch several weeks ago, so I just tried backing it out and no longer see the problem where completions are not being offered on a dot character. I do not know how to reliably determine if native libraries are being used, so this may well be covering up some other problem.
