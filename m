From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages*: Move to emacs*.pkgs
Date: Sat, 19 Dec 2020 08:37:19 +0000
Message-ID: <107152.c748442397@nixpkgs.nixlore.dev>
In-Reply-To: <107152@nixpkgs.nixlore.dev>
References: <107152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107152#issuecomment-748442397
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No reason python3.withPackages couldn't be the endorsed way, no?

Maybe I wasn't clear enough. With the approach in this PR, one *has* to use `python3.pkgs.python.withPackages` if overrides need to be taken into account. There is still a `python3.withPackages` but that won't consider the overrides unless one uses `let mypython = python3.override { self = mypython;}; in mypython;.`. This has caused quite some confusion, and that is why I think the Haskell approach is clearest.
