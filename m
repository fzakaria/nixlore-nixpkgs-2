From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: playwright test
Date: Fri, 24 Mar 2023 17:15:04 +0000
Message-ID: <217693.c1483149545@nixpkgs.nixlore.dev>
In-Reply-To: <217693@nixpkgs.nixlore.dev>
References: <217693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217693#issuecomment-1483149545
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We apparently have several (too many) solutions when it comes to packaging npm software:
1. https://github.com/svanderburg/node2nix
2. https://github.com/nix-community/dream2nix
3. https://github.com/nix-community/npmlock2nix
4. https://github.com/serokell/nix-npm-buildpackage
5. https://github.com/nix-community/napalm

I've tried a bunch of them and they all fail with different errors. As I've used node2nix in the past, I've decided to stick with it. From my understanding: playwright (PW) uses the recent "workspace" feature of package.json which isn't supported with node2nix yet (see PR https://github.com/svanderburg/node2nix/pull/200) so you have to go into the "packages" folder and run node2nix on those packages separately or create your own hybrid folder. 

I've managed to make `playwright test` work in an impure setting with some hacks (NODE_PATH, export PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true) but it's not extensively tested, trying to put it into a flake too at which point the install fails because playwright tries to install its patched browsers. Apparenty I need to use playwright-core instead https://github.com/microsoft/playwright/issues/1587 . Btw the pkgs.playwright.browsers defined at 
pkgs/development/python-modules/playwright/default.nix [dont seem to be the patched versions](https://github.com/NixOS/nixpkgs/pull/214939#issuecomment-1437195328), not sure if that matters or not (still noob to npm and playwright).
