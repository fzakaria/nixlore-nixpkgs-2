From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: remove pandoc-citeproc from dependencies
Date: Thu, 25 Mar 2021 20:58:10 +0000
Message-ID: <117611.c807474842@nixpkgs.nixlore.dev>
In-Reply-To: <117611@nixpkgs.nixlore.dev>
References: <117611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117611#issuecomment-807474842
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it here and it's exporting notes with citations to PDF, ODT, ... correctly.  Also, Zettlr is using this commando to export:

```
pandoc "$infile$" -f markdown $outflag$ $tpl$ $toc$ $tocdepth$ $bibliography$ $cslstyle$ $standalone$ --pdf-engine=xelatex --mathjax -o "$outfile$"
```

It's not using the parameter `--filter pandoc-citeproc` to use `pandoc-citeproc`.
