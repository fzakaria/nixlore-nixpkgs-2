From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sagetex: init at 3.6
Date: Wed, 29 Dec 2021 00:58:20 +0000
Message-ID: <151876.c1002345911@nixpkgs.nixlore.dev>
In-Reply-To: <151876@nixpkgs.nixlore.dev>
References: <151876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151876#issuecomment-1002345911
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't try installing this package, but with Sage installed and `st_example.tex` from https://doc.sagemath.org/html/en/tutorial/sagetex.html, the following works if I have upstream's `sagetex.py` and `sagetex.sty` in the same directory as `st_example.tex`:

```
$ pdflatex st_example.tex
$ sage st_example.sagetex.sage
$ pdflatex st_example.tex
```

Judging by the "it is not possible to build the outputs of the .sagetex.sage file", I think we are using different workflows. What breaks in your case? I understand why importing sage from Python would be a good thing to support in general, though, and hopefully we'll be able to do that next year.
