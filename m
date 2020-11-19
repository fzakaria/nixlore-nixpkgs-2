From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runLaTeX: fixed empty table of contents + refactor
Date: Thu, 19 Nov 2020 09:46:01 +0000
Message-ID: <104185.c730254429@nixpkgs.nixlore.dev>
In-Reply-To: <104185@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185#issuecomment-730254429
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I actually just noticed that when running `pdflatex` on a document with a `\tableofcontents` then an additional `*.toc` is generated. If I remove `\tableofcontents` from the document, then the `*.toc` file is not generated. 

I am not intimately familiar with corner-cases of LaTeX, but if we use the presence of `*.toc` to detect the need for an additional pass, then the same problem might arise with some other latex tables the document writes to ([`lof`, `lot`](http://joshua.smcvt.edu/latex2e/_005caddcontentsline.html)).
