From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxManualConfig: revert #221707
Date: Sat, 29 Jul 2023 00:17:36 +0000
Message-ID: <245449.c1656481771@nixpkgs.nixlore.dev>
In-Reply-To: <245449@nixpkgs.nixlore.dev>
References: <245449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245449#issuecomment-1656481771
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs since you're at it (`linuxManualConfig`), is there anything blocking us from getting rid of `allowImportFromDerivation` all-at-once by copying `configfile` during `preparePhase` after `make defconfig` and then converting all the `extraConfig` to arguments for `scripts/config` (and running git)? This way we would never have issues with `import-from-derivation` and we could mix `configfile` with `extraConfig` without headaches.
