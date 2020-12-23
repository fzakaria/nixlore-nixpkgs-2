From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Wed, 23 Dec 2020 22:51:12 +0000
Message-ID: <107491.c750516029@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-750516029
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works in a [Haskell INI library](https://hackage.haskell.org/package/ini):
```haskell
ghci> parseIni "global=10\n[global]foo=10"
Right (Ini {iniSections = fromList [("global",[("foo","10")])], iniGlobals = [("global","10")]})
```
