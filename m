From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix cross-compilation and add test
Date: Mon, 30 May 2022 10:39:06 +0000
Message-ID: <175317.c1140995778@nixpkgs.nixlore.dev>
In-Reply-To: <175317@nixpkgs.nixlore.dev>
References: <175317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175317#issuecomment-1140995778
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering whether `readelf` would work on darwin, but of course not since the produced executables are Mach-O... Maybe we can disable the cross test on darwin?

EDIT: at least that's why the aarch64-darwin build is failing... x86_64-darwin is timing out rebuilding the world, ~which is a bit weird since this PR is based on nixos-unstable~. Even x86_64-linux is building too many things, and the hashes are different on my machine. Is there a simple way to reproduce what ofborg is doing?
