From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Sat, 05 Aug 2023 18:08:50 +0000
Message-ID: <247357.c1666571176@nixpkgs.nixlore.dev>
In-Reply-To: <247357@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#issuecomment-1666571176
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I tested before the refactoring. With the new version I get this:

```
$ nix-build -A emacs-macport
error:
       … while evaluating the attribute 'emacs-macport'

         at /Users/djm/src/personal/nixpkgs/pkgs/applications/editors/emacs/default.nix:57:5:

           56|
           57|     emacs-macport = callPackage (self.sources.emacs-macport) {
             |     ^
           58|       inherit gconf;

       … while evaluating a branch condition

         at /Users/djm/src/personal/nixpkgs/lib/customisation.nix:173:8:

          172|
          173|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |        ^
          174|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: syntax error, unexpected '}', expecting '.' or '='

       at /Users/djm/src/personal/nixpkgs/pkgs/applications/editors/emacs/sources.nix:25:85:

           24|     '';
           25|     changelog = https://www.gnu.org/savannah-checkouts/gnu/emacs/news/NEWS.${version};
             |                                                                                     ^
           26|     license = lib.licenses.gpl3Plus;
```
