From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages depending on qt5, use qt514 while all-packages.nix defaults to qt515, causing incompatibilities.
Date: Wed, 07 Oct 2020 10:38:59 +0000
Message-ID: <99937.c704850218@nixpkgs.nixlore.dev>
In-Reply-To: <99937@nixpkgs.nixlore.dev>
References: <99937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99937#issuecomment-704850218
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5 is overridden for all python. I described what I know of the history here: https://github.com/NixOS/nixpkgs/issues/99458#issuecomment-703910777.
I know of one reason to use qt514: qtwebkit is broken in qt515. But maybe @ttuegel can explain 282aadbd36c6f75cde7abf62562020f7d1c15341, 282aadbd36c6f75cde7abf62562020f7d1c15341 (why does pyqt5 need to have version 5.14)?

Anyway, I think packages shouldn't blindly expect any qt5 version in python. We should somehow add a test whether a package uses inconsistend qt5 versions, but in general, packages using pyqt5 should adapt to it or override it, since adapting is almost trivial. Unfortunately, overriding isn't: Look at qutebrowser here: #98197. Unfortunately, there is no check for inconsistent dependencies implemented, I think. Almost all python+qt5 packages that use inconsistent versions should fail.
