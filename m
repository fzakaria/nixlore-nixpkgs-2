From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Fri, 18 Jul 2025 20:16:29 +0000
Message-ID: <196333.c3090612975@nixpkgs.nixlore.dev>
In-Reply-To: <196333@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#issuecomment-3090612975
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may be able to drop `PKG_CONFIG_ALLOW_CROSS` now. It will mean that targets without a `pkg-config` dependency will [fail to use `pkg-config`](https://docs.rs/pkg-config/0.3.32/src/pkg_config/lib.rs.html#606-630) and maybe fall back to non‐`pkg-config` methods, but that’s at least consistent with the non‐cross behaviour. Otherwise it will run plain `pkg-config` when there isn’t a variable for the appropriate target, because we set `PKG_CONFIG_ALLOW_CROSS`, and that seems bad.

The other alternative is setting `PKG_CONFIG_SYSROOT_DIR` per target and using one `pkg-config`, but I think our wrappers don’t work well with that at present?
