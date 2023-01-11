From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Wed, 11 Jan 2023 16:03:14 +0000
Message-ID: <210205.c1379032197@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1379032197
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After finding the discussion in #88669, I decided to drop the bootloader change. Accessibility should be the default, if you want seamless boot, it's always possible to customize this.

There's still something that I haven't verified: console.font has a default value, and it seems likely that it would conflict with this change. Maybe the default configuration shouldn't attempt to change the kernel default. https://github.com/NixOS/nixpkgs/blob/10be82858cf8d2cb8eb70f714c78f4203649eb44/nixos/modules/config/console.nix#L47-L57

I also see in #88669 that a specific variant of Terminus was chosen for maximum character coverage, but I'm not sure this is justified when the default config uses the Latin-2 variant. The in-kernel version is based on the CP437 variant.

All in all, for my personal use I would be more than happy to leave the hidpi module unchanged, but only enable the required kernel configuration. Doing that shouldn't break things for anyone and at least the option of using kernel fonts will exist.
