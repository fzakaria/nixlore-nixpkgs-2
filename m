From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Thu, 14 Jan 2021 12:36:32 +0000
Message-ID: <108739.c760169338@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-760169338
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we use `options.redshift.<option>.isDefined` to check if it exists thinking ? This way we wouldn't need to add non-settings options.

Yeah, but the `format.generate` function doesn't do that check before accessing all the values from `cfg.settings`, and it would be annoying to first filter out all unset values. I'll be thinking more about if this can be done better in the future, as an extension of freeform modules or the `pkgs.formats`.
