From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: install ruby bindings
Date: Sat, 22 Jan 2022 16:32:17 +0000
Message-ID: <155056.c1019303913@nixpkgs.nixlore.dev>
In-Reply-To: <155056@nixpkgs.nixlore.dev>
References: <155056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155056#issuecomment-1019303913
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Multiple outputs sound nice

That seems reasonable yeah.

> I'd personally also be fine if we'd do the same with the python bindings.

despite the package bringing in python/cffi as build inputs, AFAICT the python bindings are actually built separately and aren't part of the package $out anyway. There are two variants:
- the "classic" `pythonPackages.notmuch` from $src/bindings/python
- [notmuch2 cffi bindings](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/alot/notmuch.nix) from $src/bindings/python-cffi, which strangely aren't in pythonPackages (why??)
