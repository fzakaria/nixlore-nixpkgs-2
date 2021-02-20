From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Sat, 20 Feb 2021 16:49:53 +0000
Message-ID: <113592.c782713486@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-782713486
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher Here's what I just tried:

`rm -rf ~/.emacs.d/eln-cache` then run my weird test of getting lsp up and going and testing company completion. Then restart emacs and run the test again. That way the first time any sort of runtime compilation will happen, while the second time it will be cached. With `equal` used in that function, the bug consistently appeared in both runs of emacs. With `string-equal`, no bug appeared at any time.

What I have in `~/.emacs/eln-cache` after these experiments is:

```
bind-key-9c0f3992-fbecadd0.eln
use-package-bind-key-37d07c5a-c90d37de.eln
use-package-core-51a92423-a5ed66b7.eln
use-package-delight-760e6285-746f268b.eln
use-package-diminish-7ddf9f36-b69844ce.eln
use-package-ensure-02c96ed1-df4023c7.eln
```
