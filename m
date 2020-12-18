From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages*: Move to emacs*.pkgs
Date: Fri, 18 Dec 2020 19:50:16 +0000
Message-ID: <107152.c748288169@nixpkgs.nixlore.dev>
In-Reply-To: <107152@nixpkgs.nixlore.dev>
References: <107152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107152#issuecomment-748288169
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> set which contains `emacs.withPackages`. For example, to override
`emacs.pkgs.emacs.withPackages`,

This is the reason we have with Python `let mypython = python3.override { self = mypython;}; in mypython;`. An alternative to this or having to write `python3.pkgs.python.withPackages` is to move `withPackages` into the package set like Haskell does it, so you get `python3.pkgs.withPackages`. I find the Haskell approach clearest.
