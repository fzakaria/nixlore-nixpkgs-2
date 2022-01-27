From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Thu, 27 Jan 2022 23:29:22 +0000
Message-ID: <156663.c1023736451@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1023736451
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's also really weird to have the boehm-gc package depend on `nixVersions`. 

That was copying what the code was doing previously since we had every Nix variant in boehmgc's passthru.tests. I'm not sure why we had that to begin with, but I chose not to alter it.

> And having Hydra take `nixVersions` as an argument is poor style since it conveys that it depends on all versions of Nix. It's better to depend on just `nix-unstable`.

Fixing in #157072
