From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 03:48:07 +0000
Message-ID: <209586.c1434056854@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#issuecomment-1434056854
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm let me try and address your concerns.

First, the confusion between the Palantir `python-language-server` and the Microsoft `python-language-server`. [`pyls-black`][1] and [`pyls-mypy`][5] both depend on the package called `python-language-server`[^1][^2]. [On PyPI `python-language-server`][3] links to the palantir [`python-language-server`][4]. nixpkgs has never packaged the Palantir version of `python-language-server` and the Microsoft `python-language-server` was never published to PyPI. I assume the Microsoft version is interchangeable due to the language server protocol standard allowing for different implementations.

Second, I don't think the [Microsoft `python-language-server`][6] is maintained. The repository was archived in April 2022.

![image](https://user-images.githubusercontent.com/1358764/219544190-b79cedc8-fe30-4f96-a278-1f8b395afb04.png)

Are you thinking of [Pylance][7]? It is the successor to the Microsoft `python-language-server`. However, it's not open source. That's why the community created [`python-lsp-server`][8]

[^1]: https://github.com/rupert/pyls-black/blob/0f2e9ed8c0fb20f7f88fe47e11b723e311b568d6/setup.cfg#L17
[^2]: https://github.com/tomv564/pyls-mypy/blob/3b105b491a42eec304f19e6ed6da1053d12958c6/requirements.txt#L4

[1]: https://github.com/rupert/pyls-black
[3]: https://pypi.org/project/python-language-server/
[4]: https://github.com/palantir/python-language-server
[5]: https://github.com/tomv564/pyls-mypy
[6]: https://github.com/microsoft/python-language-server
[7]: https://devblogs.microsoft.com/python/announcing-pylance-fast-feature-rich-language-support-for-python-in-visual-studio-code/
[8]: https://github.com/python-lsp/python-lsp-server
