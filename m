From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between pandoc-crossref and haskell-language-server (libHShaddock)
Date: Mon, 24 Oct 2022 22:42:10 +0000
Message-ID: <197389.c1289723976@nixpkgs.nixlore.dev>
In-Reply-To: <197389@nixpkgs.nixlore.dev>
References: <197389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197389#issuecomment-1289723976
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stand corrected. There are actually two different haddock-libraries in play here, and they both have different derivation hashes.
hls builds its own here: https://hydra.nixos.org/build/195595296#tabs-buildsteps, drv: `/nix/store/pyjamsa700i5aj69lmxaw6nnkggy4cwg-haddock-library-1.10.0.drv` 
While the normal haddock is here: https://hydra.nixos.org/build/195622441, drv: `/nix/store/wh316k3ncyb3qh60cimz7ni7rvkp1x1l-haddock-library-1.10.0.drv`
Next step is to find out if this is a darwin-aarch64 issue only, and then were in nixpkgs the offending override resides.
