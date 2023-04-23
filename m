From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: tweak update script; winePackages.stable: 8.0 -> 8.0.1, winePackages.{unstable,staging}: 8.5 -> 8.7
Date: Sun, 23 Apr 2023 12:41:30 +0000
Message-ID: <227785.c1519058544@nixpkgs.nixlore.dev>
In-Reply-To: <227785@nixpkgs.nixlore.dev>
References: <227785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227785#issuecomment-1519058544
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it seems staging 8.6 is broken but fixed upstream as 8.6.1.
The nix expression asserts that `assert lib.getVersion wineUnstable == patch.version` so I couldn't just add a different version for staging. Disabling the patchset entirely when there is already a fix seems like a waste, so I opted for this temporary workaround.
