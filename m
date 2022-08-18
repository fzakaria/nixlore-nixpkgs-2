From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screeninfo: is broken on X11
Date: Thu, 18 Aug 2022 12:41:43 +0000
Message-ID: <186978.c1219445283@nixpkgs.nixlore.dev>
In-Reply-To: <186978@nixpkgs.nixlore.dev>
References: <186978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186978#issuecomment-1219445283
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know there is no infrastructure in place that lets `find_library("X11")` (in util.py) work correctly, since it has no knowledge about the Nix store or the buildInputs of screeninfo.

There used to be a `substituteInPlace` call which replaced all find_library calls with store paths, but it was removed in https://github.com/NixOS/nixpkgs/commit/e9120ab7773f8483ab41de5c48263db25665e984. I think the two load_library related substitutions need to be added back in (compare with [nextcord](https://github.com/NixOS/nixpkgs/blob/d6673a51bc974753373714c15a9a8f5c191e1336/pkgs/development/python-modules/nextcord/default.nix#L32-L38), which contains comparable code).
