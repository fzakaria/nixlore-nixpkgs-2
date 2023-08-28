From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Mon, 28 Aug 2023 02:40:45 +0000
Message-ID: <251299.c1694919926@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#issuecomment-1694919926
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think ofborg does a lot of cross eval, so 1% extra work seems rather significant.

Maybe the new items in the stage list are significant (multiple `//` on a whole `pkgs` attrset - or maybe I'm mistaken), or maybe some binding is accidentally not shared anymore.

1% extra work is based on the total allocation stat, which is a decent proxy for the amount of work done.
Could you try locally with `NIX_SHOW_STATS=1 nix-build -A`?
