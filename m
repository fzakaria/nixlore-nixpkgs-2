From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Wed, 01 Feb 2023 17:08:15 +0000
Message-ID: <213256.c1412411017@nixpkgs.nixlore.dev>
In-Reply-To: <213256@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#issuecomment-1412411017
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> :roll_eyes: I still think this is unwarranted complexity but oh well.

on balance it's probably still less complexity than the docbook book (and for docbook we didn't even have rules on how to mark things, which led to a number of inconsistencies even in this small sample).

just to reiterate, we're totally open to any other method of generating manpages that produces good output consistently. @alyssais mentioned that systemd uses docbook for its manpages as well and they look good, so we had a look at how systemd does things. it seems that they just use an ancient version of the stylesheets and an old version of the docbook dtd, which affords them some features our toolchain doesn't seem to have?

the point here isn't just to remove docbook, building the manpages isn't expensive enough to warrant a change on that grounds alone. it's also because the manpages could be a lot better, and any format to write them that allows this (without closure size explosions) is going to be great.
