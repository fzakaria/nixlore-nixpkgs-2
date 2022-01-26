From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 18:46:37 +0000
Message-ID: <156663.c1022488929@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1022488929
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Alright, I liked your suggestions of `nixVersions` so see how it looks now.

TL;DR: 
* `callPackage tools/package-management/nix` returns an attrset of all nix versions (`nix_2_3`, ..., `nix_2_6`, `stable`, `unstable`)
* `all-packages.nix` puts that in a `nixVersions` attr at the top-level.
* We define `nix = nixVersions.stable` at the top-level
* `nixUnstable` is made an alias of `nixVersions.unstable`
* `nix_2_x` top-level attrs are now aliases of `nixVersions.nix_2_x`. (IMHO we should remove them outright in a future release)

Much less duplication all around
