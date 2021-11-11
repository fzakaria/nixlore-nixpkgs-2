From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.qiling: 1.3.0 -> 1.4.0, unicorn: 1.0.3 -> 2.0.0-rc4
Date: Thu, 11 Nov 2021 22:56:38 +0000
Message-ID: <145273.c966683503@nixpkgs.nixlore.dev>
In-Reply-To: <145273@nixpkgs.nixlore.dev>
References: <145273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145273#issuecomment-966683503
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shipping a x.0.0-rc version for a stable release

Staying with the stable unicorn release would lead to the same hack for `qiling` as we do for `angr`. `angr` has an override for the `unicorn` release. Python module should not do this but it was accepted as an option of last resort. Going with `rc` may not be optional for `manticore` but for `qiling` wouldn't introduce more hacks.

> disabling tests that are broken by the new unicorn

`manticore-0.3.5` is broken (https://hydra.nixos.org/build/157321677) already. At the moment there seems to be no way around disabling tests even if we stick to the older `unicorn` release.
