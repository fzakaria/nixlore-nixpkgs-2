From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Thu, 18 Feb 2021 21:33:17 +0000
Message-ID: <93629.c781649025@nixpkgs.nixlore.dev>
In-Reply-To: <93629@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#issuecomment-781649025
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased after cc8a4227c1bf3638a7997cd5772b2d08ef2d903b added a conflicting line in `nixos/tests/all-tests.nix`.

@aanderse indeed it would make sense to upstream a few relevant settings (eg. `SystemCallFilter=`), but other settings:
- may be found **too complex** (eg. `RootDirectory=` needs `InaccessiblePaths=` and `UMask=` and `RuntimeDirectory=` and `BindReadOnlyPaths=` for paths specific to the Linux distribution);
- or **opinionated** because redundant (eg. `DynamicUser=true` currently implies `ProtectSystem="strict"`), to prevent a future unintended relaxing, either in NixOS to make a new feature work, or by systemd changing implied options;
- or would need to be **removed from upstream or overridden** (eg.: `User=nobody` or `CapabilityBoundingSet=CAP_NET_BIND_SERVICE`).

So, even though I can understand the immediate gain you mention in identifying and upstreaming relevant changes, my opinion so far is that:
- on a human level, it's too much **cognitive load** for me to adapt, explain, justify and beg a new upstream each time I try to better harden a service. An hardening which has generally already taken me several hours of boring bisects and tests of the settings. The more I'm willing to do is to mention those settings to upstream to let it take what it wants on its own;
- on a technical level, I find it is a pain to solve and maintain a coherent config with upstream's config in the mix, I find it more secure to not rely on upstream's knowledge and choices of security, but to have a single service config in NixOS, clearly using all the latest available hardening settings, and hopefully written by people **who primarily care about security** and are gaining experience by doing it on many other services.
