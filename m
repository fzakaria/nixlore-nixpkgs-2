From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blackfire: init at 1.44.0
Date: Mon, 05 Oct 2020 06:21:36 +0000
Message-ID: <99601.c703423482@nixpkgs.nixlore.dev>
In-Reply-To: <99601@nixpkgs.nixlore.dev>
References: <99601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99601#issuecomment-703423482
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, separate files are better for automated updates (that reminds me I still need to write an `updateScript`) and as fair as I can tell the dependencies to other extensions are done through the PHP attribute, which I am passing to `callPackage` (would be nicer if the extensions were a separate scope with its `callPackage` but top-level `callPackage` seems to work now). Also I do not think blackfire depends on anything, or anything on blackfire.

Though there are [some incompatible extensions](https://blackfire.io/docs/up-and-running/installation#install-the-php-probe), maybe we could assert that they are not enabled at the same time?
