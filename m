From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Sat, 04 May 2024 21:06:11 +0000
Message-ID: <244612.c2094397239@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-2094397239
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 195 reverse dependencies of reticulate on CRAN today (there are probably some more on Bioconductor).  Most of these wrap useful python libraries for R users. I'm thinking that this would warrant a new type of override in our beloved default.nix, where we could add py packages to a growing python environment, which would then be collected and linked to reticulate as described above.   

You can check the rev deps like so:
(`crandep::get_dep("reticulate", type = paste("Reverse", c("imports", "depends",  "linking to"), sep = " "), scrape = TRUE)`)
