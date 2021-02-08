From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkvtoolnix: 51.0.0 -> 53.0.0
Date: Mon, 08 Feb 2021 19:16:11 +0000
Message-ID: <112384.c775378951@nixpkgs.nixlore.dev>
In-Reply-To: <112384@nixpkgs.nixlore.dev>
References: <112384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112384#issuecomment-775378951
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @ryantm any idea why would @r-ryantm stop updating this package? It used to work until recently.
> 
> Failed to build. Error msg:
> 
> ```
> ** The internal version of the libEBML library is supposed to be used,
> *** but it was not found in "lib/libebml. If this is a clone from the
> *** git repository then submodules have to be initialized with the
> *** following two commands:
> ***
> *** git submodule init
> *** git submodule update
> ```
> 
> More details at https://r.ryantm/log/

That's caused by mkvtoolnix now requiring libebml 1.4.1. Since Nixpkgs contains libebml 1.4.0, the mkvtoolnix configure script fails to find the library and attempts to fall back to the bundled copy, which it also fails to find.

This PR also updates libebml to address this problem.
