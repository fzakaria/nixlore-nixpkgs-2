From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Sun, 13 Aug 2023 17:07:12 +0000
Message-ID: <243390.c1676414532@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1676414532
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm you do make a good point, though I also think we could optimise the generators more. Check out https://github.com/NixOS/nixpkgs/pull/248945 where I did that for TOML, maybe you can give it a go?

Still, it might be good to give users at least the option to pick between eval-time and build-time generation for use-cases like these. I think this should then be integrated into `pkgs.formats` though, e.g. such that there's a standard flag like `pkgs.formats.toml { evalTimeGenerator = true; }`, instead of having to use `lib.generators` directly.
