From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Thu, 21 Apr 2022 21:20:13 +0000
Message-ID: <168175.c1105771743@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1105771743
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on how this function is used in nixpkgs at this day the regex approach seems better. regex caching does mean that large numbers of infixes increase memory usage, costing about 900 bytes per infix. it seems to be a reasonable tradeoff. a single regex costs about 10µs to compile while a single short substring costs about 0.4µs. the cost of regex compilation is a one-time overhead, iterating over substrings is not.

would say the regex version is preferrable.
