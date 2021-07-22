From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdaPackages: Don't build broken packages on hydra
Date: Thu, 22 Jul 2021 15:26:14 +0000
Message-ID: <131089.c885003534@nixpkgs.nixlore.dev>
In-Reply-To: <131089@nixpkgs.nixlore.dev>
References: <131089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131089#issuecomment-885003534
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm missing something but shouldn't broken packages not be built by hydra by default?

They won't be built indeed, but `hydraPlatforms = [];` also prevents them from being evaluated which prevents error messages about the package being broken from showing up in the eval errors tab.

We have tried to keep the `haskell-updates` evaluation errors tabs as clean as possible historically since it helps a lot when actual eval errors that cause issues occur.
