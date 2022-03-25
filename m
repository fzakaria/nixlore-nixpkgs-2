From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: use lib.recursiveUpdate instead of // operator
Date: Fri, 25 Mar 2022 11:22:16 +0000
Message-ID: <165259.c1078924526@nixpkgs.nixlore.dev>
In-Reply-To: <165259@nixpkgs.nixlore.dev>
References: <165259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165259#issuecomment-1078924526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> spirit of RFC42

It's almost half-way there. The other important bit is that the config isn't `extra`. You could move the non-extra options into the `settings` submodule. That way you can reuse module system logic instead of a custom merge function. You should also use `(pkgs.formats.json {}).type`, which has a better merging behavior and a better description.
