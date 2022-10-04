From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 04 Oct 2022 09:51:26 +0000
Message-ID: <194367.c1266691684@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1266691684
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I had overlooked the last line of your report.

We can try 

```nix
haskell-language-server = disableCabalFlag "fourmolu" super.haskell-language-server.override { hls-fourmolu-plugin = null; }
```
either in a local override of your nixpkgs (be careful to apply it to `haskellPackages.haskell-language-server`

or in nixpkgs in `pkgs/development/haskell-modules/configuration-darwin.nix` after the line saying `} // lib.optionalAttrs pkgs.stdenv.isAarch64 {  # aarch64-darwin }`.
