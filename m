From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: wrap phase running actions of genericBuild into a function
Date: Mon, 08 May 2023 09:42:12 +0000
Message-ID: <230468.c1538068493@nixpkgs.nixlore.dev>
In-Reply-To: <230468@nixpkgs.nixlore.dev>
References: <230468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230468#issuecomment-1538068493
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can use something like `declare -F runPhase > /dev/null && runPhase build || eval "${!buildPhase:-$buildPhase}"` as a starting point, then drop the legacy method once the latest nixpkgs version that does not export `runPhase` enters EOL.

By the way, maybe it is a little bit late now, but IMHO since the implementation of `nix develop` is coupling with `stdenv`, we should standarize a set of stable interface that will be implemented by `stdenv` and can be safely used by externel tools, to avoid more compatibility issues.
