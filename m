From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Sun, 29 Jan 2023 13:03:51 +0000
Message-ID: <213256.c1407658155@nixpkgs.nixlore.dev>
In-Reply-To: <213256@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#issuecomment-1407658155
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just stick to DocBook for man pages?

guess we can do that too if that's the preferred way, as long as we move away from docbook for `configuration.nix(5)` :shrug: the mdoc-native manpages are a lot nicer though than what docbook produces (with more semantic markup for things, less unexpected line break points, and literals that don't look entirely like inline text).

also note that python can totally read `mandoc -Thtml` output, so there's no reason why we shouldn't be able to run mandoc as part of the html manual build process, have it produce html, and natively integrate that into the html manual with full crossref support.
