From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When installing xetex (in TeXLive) the font cache is not initialized properly
Date: Fri, 09 Oct 2020 16:26:49 +0000
Message-ID: <100086.c706278290@nixpkgs.nixlore.dev>
In-Reply-To: <100086@nixpkgs.nixlore.dev>
References: <100086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100086#issuecomment-706278290
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the code that makes the fontconfig file: https://www.tug.org/texlive//Contents/live/tlpkg/tlpostcode/xetex.pl

It looks like you need to add the directories in `$texdir/texmf-dist/fonts` to the font path list, `config.fonts.fonts` in NixOS:
```Perl
      for my $t (qw/opentype truetype type1/) {
        print FONTSCONF "  <dir>$texdir/texmf-dist/fonts/$t</dir>\n";
      }
```
