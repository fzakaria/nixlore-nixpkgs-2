From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re-add ghcjs
Date: Mon, 09 Aug 2021 16:09:18 +0000
Message-ID: <133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133271
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
`ghcjs` was removed in https://github.com/NixOS/nixpkgs/commit/cb4346597f033750a432f0161eb5d2c426776960 . At https://github.com/NixOS/nixpkgs/issues/130584 @peti explains it was already broken at that time.

I'm going to try to get it working again.

Here's what I've found so far:
* The "broken" comment cited [this hydra page](https://hydra.nixos.org/build/129701778). The [build log](https://hydra.nixos.org/build/129701778/nixlog/3) ends with the error `Unsupported cabal-version 2.1.`. (Generally, this means a project's `.cabal` file needs to be updated to list a newer cabal-version.)
* I think (haven't verified) that the error was in reference to [`ghcjs.cabal` at revision e87195eaa2bc7e320e18cf10386802bc90b7c874 of the ghcjs project](https://github.com/ghcjs/ghcjs/blob/e87195eaa2bc7e320e18cf10386802bc90b7c874/ghcjs.cabal).
* Since then, `ghcjs.cabal` has been changed to say `Cabal-Version: 2.4`, which should solve that problem.

So, my next step will simply be to try putting back `ghcjs` at a newer version and see if it works.

**Metadata**

* homepage URL: https://github.com/ghcjs/ghcjs
* source URL: https://github.com/ghcjs/ghcjs
* license: mit
* platforms: unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133271
