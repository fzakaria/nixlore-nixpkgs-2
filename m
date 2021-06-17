From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Thu, 17 Jun 2021 15:52:51 +0000
Message-ID: <116274.c863358394@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-863358394
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think renaming coreutils to gnu-coreutils is a good idea.  coreutils is the name of the package name on in every other package manager (even ones where the base system doesn't use GNU coreutils, like pkgsrc), and is really just the canonical name of the package.  Why can't we have `coreutils` being GNU coreutils, `uutils` or `uutils-coreutils` being uutils, and stdenv.coreutils being the default?

I think we also need to make a policy decision here about whether we _want_ stdenv to be portable.  Would a bsdStdenv be acceptable, where the GNU coreutils are replaced with those from a BSD base system?  What about a zshStdenv or a dashStdenv?  I'm worried about stdenv becoming very difficult to maintain if it has to end up full of hacks for every coreutils alternative or POSIX-ish shell implementation.
