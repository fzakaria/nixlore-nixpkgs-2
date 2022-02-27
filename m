From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: Jupyter Book
Date: Sun, 27 Feb 2022 12:06:38 +0000
Message-ID: <132686.c1053534639@nixpkgs.nixlore.dev>
In-Reply-To: <132686@nixpkgs.nixlore.dev>
References: <132686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132686#issuecomment-1053534639
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too tried to package jupyter-book, and I realized after a while that there are tons of new python packages to add as dependencies. Plus, I stumbled upon some issues upstream, example: 

- https://github.com/executablebooks/MyST-NB/blob/52f7fb7f4b36ad5ac12a6625a78403b8b2dfd36b/setup.cfg#L47
- https://github.com/jupyter/nbclient/issues/201

And I stopped with packaging the dependency `myst-nb`. If anyone is interested, all my work is at:

https://github.com/doronbehar/nixpkgs/tree/pkg/jupyter-book

I won't continue working on this. The work left to be done, besides waiting for upstream to release a new version of myst-nb and fix the `nbclient` tests failing, is to package the commented out packages in `jupyter-book/default.nix`.
