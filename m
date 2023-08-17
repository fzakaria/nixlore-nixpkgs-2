From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arm-trusted-firmware: tell Makefile how our C compilers are named
Date: Thu, 17 Aug 2023 04:41:24 +0000
Message-ID: <247922.r1581765857@nixpkgs.nixlore.dev>
In-Reply-To: <247922@nixpkgs.nixlore.dev>
References: <247922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247922#pullrequestreview-1581765857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but I'm currently unable to test this (beyond building it, which I did do).

Something in Binutils 2.39 or 2.40 broke `arm-trusted-firmware`'s wake-from-sleep on RK3399.  Nixpkgs aggressively deletes old binutils -- **except for vendor toolchains,** which I will probably be forced to switch to.

So I haven't been able to rebuild ATF for the last ~year :rage: .  ATF is annoyingly fragile.  I should probably just bite the bullet and accept that I have to use the vendor toolchains like normal people do.  It's kinda sad that that is the only way to pin binutils on nixpkgs.

Reviewed-by: ghost <ghost@users.noreply.github.com>
