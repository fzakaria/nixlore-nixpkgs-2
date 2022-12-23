From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 23 Dec 2022 20:37:21 +0000
Message-ID: <201859.c1364321789@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1364321789
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About those 2:

```
tests.writers.x86_64-darwin
tests.writers.x86_64-linux
```

I don't think it is a good idea to break tests, so it would be interesting to fix them. From the look of it, the issue is the `writePyPy{2.3}`, that we could either remove/comment for now or try to fix PyPy derivation.

However PyPy is kinda messy right now because independent if you're trying to compile PyPy2 or PyPy3 it seems you always need a working Python 2 interpreter. Any fix for this?
