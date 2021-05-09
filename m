From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eukleides: (How) is mktexlsr(.pl) in texlive supposed to be invoked?
Date: Sun, 09 May 2021 09:30:23 +0000
Message-ID: <122118.c835763563@nixpkgs.nixlore.dev>
In-Reply-To: <122118@nixpkgs.nixlore.dev>
References: <122118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122118#issuecomment-835763563
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, [auctex](https://github.com/NixOS/nixpkgs/blob/cf395160355536ee699161fded986cfc1b9a585d/pkgs/tools/typesetting/tex/auctex/default.nix) and [noweb](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/literate-programming/noweb/default.nix) are existing packages which provide LaTeX packages on the side. They both divert the TeX files to the `tex` output, and set `passthru.tlType`, `passthru.pkgs` as Dmitry said. Then users will be able to do `texlive.combine { inherit (texlive) scheme-small; inherit eukleides; }` to use it.

See also https://nixos.org/manual/nixpkgs/unstable/#sec-language-texlive-custom-packages

If the LaTeX package is needed at build time, then you probably need to set `TEXINPUTS=$tex/...:$TEXINPUTS` manually.
