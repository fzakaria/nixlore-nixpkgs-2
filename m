From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: get system type from pkgs instance
Date: Thu, 04 Aug 2022 11:17:52 +0000
Message-ID: <182983.c1205118710@nixpkgs.nixlore.dev>
In-Reply-To: <182983@nixpkgs.nixlore.dev>
References: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983#issuecomment-1205118710
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it makes sense to still merge this PR, at least until `pkgs` is deprecated?

It would be better to set `nixpkgs.{host,build}Platform` instead, as those are more accurate and future proof than `system`, but that may be too disruptive for this release cycle, because we can't force users to migrate their configs to use these options yet, and they're mutually exclusive, to avoid ambiguities.

In theory, all modules should/can/do read the `pkgs` module argument (including `pkgs.stdenv.hostPlatform`) instead of reading any `nixpkgs.*` values, which means that we generally shouldn't have to set any of those `system`-like options when we bypass most of `nixos/.../nixpkgs.nix`.
Or arguments since #177012.
Is it not possible for you to remove the `system` argument from your flake's `nixosSystem` call after #177012? If not, what is the error message and trace?

> With #177012, maybe `system` could also fallback to `null` when `builtins.currentSystem` is not available (as to avoid having to set `system = null` on the flake)?

That's a sensible addition to help non-flake `pure-eval = true` users. `lib.nixosSystem` should force `system = null` though, even in impure mode, so I don't think we can remove it from the flake.
