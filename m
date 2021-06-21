From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.texdoc: build Data.tlpdb.lua
Date: Mon, 21 Jun 2021 09:55:13 +0000
Message-ID: <127492.c864900426@nixpkgs.nixlore.dev>
In-Reply-To: <127492@nixpkgs.nixlore.dev>
References: <127492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127492#issuecomment-864900426
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there something missing? Do the sources for the default tex packages in nixpkgs even contain docs?

Yes they do, it's just that the `pkgFilter` is not very transparent.

Every texlive package is split into up to four packages with `tlType` respectively `bin`, `run`, `doc`, `source`. Your attempt installs the `run` and `bin` parts of `scheme-full` and your other packages, plus everything of `core` and `texdoc`. To get docs for other packages, add them to the list after `elem pname`. See also https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-user-guide.

Eventually, one should be able to do `elem tlType [ "bin" "doc" "run" ]` to install all the docs, but that one fails for now.
