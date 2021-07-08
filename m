From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idutils: is marked broken but just needs gnulib update
Date: Thu, 08 Jul 2021 14:40:32 +0000
Message-ID: <129658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129658
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package idutils is broken (and marked broken). It doesn't build because:
*  The code being fetched from savanah requires a newer version of gnulib:
** the gnulib version dated 20210702 works
* An update to gnulib requires updating idutils configure.ac to using autoconf 2.64
** fixable via substituteInPlace
* Parts of gnulib that ship inside idutils are obsolete and interfere with the latest gnulib (they need to be removing before build)
** Everything under gnulib-tests needs removal except Makefile.am

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: idutils
current version: 4.6
desired version: 4.6   (using gnulib 20210702)

###### Notify maintainers
maintainers: no maintainers

###### Note for maintainers
Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129658
