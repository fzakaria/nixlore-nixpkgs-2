From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/security/rngd: Disable by default
Date: Wed, 26 Aug 2020 08:58:58 +0000
Message-ID: <96092.c680753042@nixpkgs.nixlore.dev>
In-Reply-To: <96092@nixpkgs.nixlore.dev>
References: <96092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96092#issuecomment-680753042
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nbraud Perhaps we should remove rngd altogether, but this is the only hardware that rngd helps for anyway.

Removing the `rngd` module would make sense at this stage, yes.  It's a fair bit more work (as default configuration, documentation, and other modules need to be updated) and I'm unsure how to deal with it breaking backwards compat (removing the options under `security.rngd` might cause people's config to fail to evaluate).

It's possible some people might want `rngd` (the program) to deal with hardware RNGs that the kernel doesn't detect as such (I have a couple such devices, that provide a random stream over (emulated) USB-serial) but it doesn't seem to be a configuration that the module supports anyway (so there would be no loss of functionality)

> If someone explicitly enables it presumably they want it for their devices?

Presumably, but (as mentioned above) there doesn't seem to be a way, in the module, to point `rngd` at a custom device.
