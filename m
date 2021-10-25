From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell: python ImportError: cannot import x, PYTHONPATH is not set
Date: Mon, 25 Oct 2021 12:28:37 +0000
Message-ID: <141359.c950874886@nixpkgs.nixlore.dev>
In-Reply-To: <141359@nixpkgs.nixlore.dev>
References: <141359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141359#issuecomment-950874886
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this was very helpful! :slightly_smiling_face: In fact, I think I encountered the same problem despite the package in question not being installed globally (and not being `scipy`). Adding
```
export PYTHONPATH=${python}/${python.sitePackages}:$PYTHONPATH
```
to `shellHook` solved it.
