From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: fix x86_64-darwin build
Date: Sat, 26 Jun 2021 22:24:03 +0000
Message-ID: <128204.c869068569@nixpkgs.nixlore.dev>
In-Reply-To: <128204@nixpkgs.nixlore.dev>
References: <128204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128204#issuecomment-869068569
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick comments everyone! I've fixed the inputs as per @SuperSandro2000's suggestion.

I've also checked out @xworld21's question about downstream dependents, and think they are right. On both `x86_64-darwin` and `x86_64-linux`, unconditionally moving `twelf` and `celf` to the new `smlnj` seems to work fine. `jonprl` is [already broken and linux-only](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/logic/jonprl/default.nix#L32-L33), but I see no obvious reason why, if these were fixed, why it should work with `smlnjBootstrap` but not the new `smlnj`. So I've done this too.
