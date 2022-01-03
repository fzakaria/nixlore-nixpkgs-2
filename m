From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell-updates] Packages fail with a linker error on darwin
Date: Mon, 03 Jan 2022 09:38:12 +0000
Message-ID: <152859.c1003970528@nixpkgs.nixlore.dev>
In-Reply-To: <152859@nixpkgs.nixlore.dev>
References: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859#issuecomment-1003970528
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've rebuilt the `/nix/store/dm5wmj1k92jxs6w78548x648nn5gyfds-http-client-tls-0.3.5.3` locally and now it works. Must be some sort of corruption. Can somebody with Hydra rights, please, restart the build for https://hydra.nixos.org/job/nixpkgs/haskell-updates/haskellPackages.http-client-tls.x86_64-darwin ?

Restarting that job won't actually rebuild it, since the output path is already in the store / the binary cache… We either need to wait for a natural rebuild or inject some kind of change into the relevant drvs.
