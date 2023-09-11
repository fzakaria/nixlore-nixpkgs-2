From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] burpsuite: 2023.7.2 -> 2023.10.2.4, add Professional Edition
Date: Mon, 11 Sep 2023 08:35:19 +0000
Message-ID: <251397.c1713424273@nixpkgs.nixlore.dev>
In-Reply-To: <251397@nixpkgs.nixlore.dev>
References: <251397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251397#issuecomment-1713424273
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix discord recommended i roll this into this pr, so support for professional edition has been added as an argument:
`(burpsuite.override { proVersion = true; })`

i tried other methods but many of them clobber the fhsenv that is created, and i didn't want to go too heavy on obscure substitutions. ultimately the only thing that changes is the jarfile. everything else is the same - license activation happens at first-runtime.

confirmed that the argument swapping switches versions correctly on my install.

would supersede https://github.com/NixOS/nixpkgs/pull/168414, which would need updating anyway.
