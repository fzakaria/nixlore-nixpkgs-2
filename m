From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 19:13:30 +0000
Message-ID: <125308.c869049080@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869049080
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can set this up similar to wrapping neovim in home-manager but since there's only a packages input on the `wrapOBS` function and not a way to pass in your own `obs-studio` to be wrapped it'll either: be a breaking change removing the `package` option from the module, or risk that users set pluggins and set their own package resulting in the pluggins not actually being wrapped in.

I think I'll go with an alternative route for now, leaving it as-is and just fixing the link path but if a way to pass in your own `obs-studio` is added to `wrapOBS` then we can move it fully over
