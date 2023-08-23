From: "pietdevries94" <pietdevries94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.34.3 > 1.37.0
Date: Wed, 23 Aug 2023 10:33:39 +0000
Message-ID: <246551.c1689717008@nixpkgs.nixlore.dev>
In-Reply-To: <246551@nixpkgs.nixlore.dev>
References: <246551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246551#issuecomment-1689717008
X-GitHub-Login: pietdevries94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the passthru driver is bad, in one of our projects we need to override the playwright-test version but it doesnt impact the driver version (or vice-versa, dont remember). I've made this hackish change to avoid the silent mismatch but didn't have time to clean it up #249738

Is there something I can do to help here?

> Can we bump this to 1.37.1? https://github.com/microsoft/playwright/releases/tag/v1.37.1

Because the nixpkgs version is coupled with playwright-python, that is not possible, because that package still uses 1.37.0 :(

For this use case, I made my own flake which only provides the driver and playwright-test. It has no instruction on how to use it currently, but it auto updates nightly and I use it in a big project. 

https://github.com/pietdevries94/playwright-web-flake
