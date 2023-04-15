From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sat, 15 Apr 2023 17:07:56 +0000
Message-ID: <226300.c1509894879@nixpkgs.nixlore.dev>
In-Reply-To: <226300@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#issuecomment-1509894879
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just asking, why does log4cpp/spdlog need to be added to everything that uses gnuradio? It seems to be a core component, isn't possible to propagate it from the gnuradio package?

Indeed it's a core component of every package in `gnuradio.pkgs`, but not to _every_ package that is built using `gnuradio.mkDerivation`. The only exceptions are `inspectrum` and `gqrx` which seem to not depend on `log4cpp` directly. However perhaps your suggestion is the correct thing to do anyway, since it'd probably not affect these 2 exceptions anyway.
