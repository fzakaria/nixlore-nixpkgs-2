From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Mon, 04 Sep 2023 09:59:05 +0000
Message-ID: <252769.c1704972913@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1704972913
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a duplicate, that issue was from someone who was trying to build Qtile from its master branch.

Qtile in nixpkgs-unstable is currently failing to build because of https://github.com/NixOS/nixpkgs/pull/252901 or https://github.com/NixOS/nixpkgs/pull/247249 because those packages were updated without waiting for Qtile to release a version that supports them.

For people running qtile from nixos-unstable, you should install `cairocffi` and `xcffib` from `nixos-23.05` to make Qtile build again. Once Qtile releases 0.23.0, we will update the package in unstable and then the dependencies will align again. This is probably still some time in the future though.
