From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape doesn't use NixOS Latex environment
Date: Thu, 03 Aug 2023 15:17:25 +0000
Message-ID: <246184.c1664178463@nixpkgs.nixlore.dev>
In-Reply-To: <246184@nixpkgs.nixlore.dev>
References: <246184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246184#issuecomment-1664178463
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem was I also installed texmacs which was adding its own version of pdflatex to PATH.

That should only happen when you launch inkscape through texmacs (i.e. via its file packer), as texmacs only adds texlive to PATH in its wrapper. And even then it should be the version from last year and not a 20 years old one, so I have no clue what's going on here. I also don't understand why the texmacs-wrapper adds texlive.combined.scheme-basic to PATH in the first place as texmacs has nothing to do with TeX or emacs and it appears to work just fine without it.

> Maybe the package should be forced to use the latex environment declared by NixOS config.

Generally, the inkscape derivation cannot change its behaviour dependent on NixOS configuration option. What would be possible is to add texlive when inkscape is added with `inkscape.override { withTeXLive = true; }`, but I'm not really convinced of the usefulness.
