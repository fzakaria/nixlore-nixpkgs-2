From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Thu, 14 Apr 2022 08:45:16 +0000
Message-ID: <168064.c1098867695@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1098867695
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there. Sorry, I was on a short vacation.

Yes, it is correct that some plugins are currently disabled on ghc 8.10.7.

The list can be found in `configuration-ghc-8.10.x.nix`:
```
  haskell-language-server = appendConfigureFlags [
      "-f-fourmolu"
      "-f-stylishhaskell"
      "-f-brittany"
      "-f-hlint"
    ] …
```
For every of those plugins there was a specific reason that it was hard to build on ghc 8.10.7.

I don’t know how much work it will be to get them running, because this is apparently a combination of ghc version and dependency versions, which upstream never tested with. Let’s keep this issue open to track if we can fix some of them.
