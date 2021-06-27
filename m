From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basictex
Date: Sun, 27 Jun 2021 08:04:53 +0000
Message-ID: <127673.c869120025@nixpkgs.nixlore.dev>
In-Reply-To: <127673@nixpkgs.nixlore.dev>
References: <127673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127673#issuecomment-869120025
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `texlive.combine` you can choose one or more predefined subset of packages (`scheme-minimal`, `scheme-small`, `collection-math-science`, etc), but you can even pick the packages you strictly require manually.

For example, to make a beamer slideshow using xetex, unicode-math and pgf:
```
texlive.combine {
  inherit (texlive)
    texlive-scripts xetex unicode-math
    listings caption infwarerr kvoptions
    latex-tools-dev beamer;
}
```
which is around 270MB. So, if you're only concerned about the size, this problem is already solved.

There is also a tool that generates the exact texlive closure you need to build a given document: https://github.com/Mic92/tex2nix
