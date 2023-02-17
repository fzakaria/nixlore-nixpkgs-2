From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 04:12:52 +0000
Message-ID: <209586.c1434073388@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#issuecomment-1434073388
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs has never packaged the Palantir version of `python-language-server`

Incorrect: https://github.com/NixOS/nixpkgs/blob/release-20.03/pkgs/development/python-modules/python-language-server/default.nix

> the Microsoft `python-language-server` was never published to PyPI

Naturally not, since it's not written in Python :P

> I assume the Microsoft version is interchangeable due to the language server protocol standard allowing for different implementations

"Interchangeable" would be a very strong word when you consider the different behaviors and feature sets of LSP implementations.

> Are you thinking of [Pylance](https://devblogs.microsoft.com/python/announcing-pylance-fast-feature-rich-language-support-for-python-in-visual-studio-code/)? It is the successor to the Microsoft python-language-server. However, it's not open source. That's why the community created [python-lsp-server](https://github.com/python-lsp/python-lsp-server)

Incorrect, [python-lsp-server](https://github.com/python-lsp/python-lsp-server) is a fork of the Palantir one, written in Python, and not related to the Microsoft one. (See for example https://github.com/python-lsp/python-lsp-server/issues/4)

You are right that Microsoft's Python Language Server has reached EOL. But I'd encourage you to completely separate any PR affecting it from any of the Palantir stuff. I also believe that it still has users in Nixpkgs, and remains a perfectly good language server, so I wouldn't be in a rush to remove it.
