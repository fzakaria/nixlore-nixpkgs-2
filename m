From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: 0.38.0 -> 1.0.0
Date: Sun, 30 Jul 2023 01:42:47 +0000
Message-ID: <246116.c1656991961@nixpkgs.nixlore.dev>
In-Reply-To: <246116@nixpkgs.nixlore.dev>
References: <246116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246116#issuecomment-1656991961
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have a bit of a weird error here. I think it's the following:
Even though it looks better to reuse `pname` for the source fetcher, `mkYarnPackage` uses the source' `package.json` to define a bunch of settings, and it creates a weird catch 22 loop. I would just change it back to not reusing pname in the source. It's probably the easiest way to avoid this, unless you want to go mess with https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
