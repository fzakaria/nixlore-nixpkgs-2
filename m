From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Fri, 16 Apr 2021 00:02:19 +0000
Message-ID: <116365.c820814088@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-820814088
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, one more update on my branch. Singular can optionally use `4ti2`, `bertini`, `normaliz` and `topcom` but does not require those packages. However, documentation-building (`make singular.hlp` is what I am testing, specifically) fails if those packages do not exist [0]. It would be good to package everything eventually, but (given that we never generated documentation before) I have disabled five sections of the manual that use the four missing packages for the time being. This way, we can parallelize the packaging work and still move forward with the Sage update.

[0] I believe this is a bug, because `doc2tex.pl` accepts arguments such as `-exclude bertini` which should skip sections, but that doesn't work for processing `singular.doc`. Apparently, the script handles the argument properly in `HandleExample` but there seems to be a bug in `HandleLib` (it forwards the tag when calling `make` recursively, but that does not lead to skipping the section).
