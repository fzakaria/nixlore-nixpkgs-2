From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoBuildHook: do not use when buildPhase is set
Date: Sun, 28 Feb 2021 15:32:13 +0000
Message-ID: <114669.c787470564@nixpkgs.nixlore.dev>
In-Reply-To: <114669@nixpkgs.nixlore.dev>
References: <114669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114669#issuecomment-787470564
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace That's even better! I just suggested landing this on master because it would reduce the urgency of fixing it the "proper" way for all affected packages, but if you were already planning to fix the channel-blocking ones quickly then it's definitely the best approach. Thanks a lot!

Since I guess most packages won't be channel-blocking, here's a list of maintainers of affected packages (excluding `gnome-tour` and `fractal` which were already mentioned):
* `gnome-podcasts`: GNOME maintainers
* `shortwave`: @lasandell 
* `contrast`: @jtojnar 
* `zcash`: @rht @tkerber 
* `gnvim`: @minijackson 
* `newsflash`: @MetaDark 
* `sequoia`: @minijackson, @doronbehar

If you were tagged above, you were using `buildRustPackage` but overriding its buildPhase, which might be a sign that you can benefit from recent improvements in the Rust infrastructure (`cargoSetupHook` in particular).
