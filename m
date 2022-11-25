From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-katex: 0.1.9 -> 0.1.10
Date: Fri, 25 Nov 2022 19:45:36 +0000
Message-ID: <202412.r1194736203@nixpkgs.nixlore.dev>
In-Reply-To: <202412@nixpkgs.nixlore.dev>
References: <202412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202412#pullrequestreview-1194736203
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed to be working.

Tested with test.md:

```md
# Test

$\displaystyle \frac{1}{\Bigl(\sqrt{\phi \sqrt{5}}-\phi\Bigr) e^{\frac25 \pi}} = 1+\frac{e^{-2\pi}} {1+\frac{e^{-4\pi}} {1+\frac{e^{-6\pi}} {1+\frac{e^{-8\pi}} {1+\cdots} } } }$
```

Running:

```sh
pandoc -t html --filter ~/src/nixpkgs/result/bin/pandoc-katex \
        --css https://cdn.jsdelivr.net/npm/katex@0.13.9/dist/katex.min.css \
        --css https://pandoc.org/demo/pandoc.css \
        --standalone -o output.html test.md
```

Reviewed-by: pacien <pacien@users.noreply.github.com>
