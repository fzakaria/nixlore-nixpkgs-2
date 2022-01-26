From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 10:09:12 +0000
Message-ID: <156663.c1022050528@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1022050528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO splitting it into multiple files makes it _harder_ to maintain, not easier.

I'm ok with `common.nix`, but having the `nix =` definition in `all-packages.nix` along with a bunch of duplication is annoying. It'd be nicer if those things were in an attrset together. `all-packages.nix` could just do `inherit nixVersions; nix = nixVersions.stable` "forever". Too radical?
