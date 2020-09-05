From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/adapters.nix: add isStatic when static stdenv adapter is used
Date: Sat, 05 Sep 2020 01:04:56 +0000
Message-ID: <97047.c687502649@nixpkgs.nixlore.dev>
In-Reply-To: <97047@nixpkgs.nixlore.dev>
References: <97047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97047#issuecomment-687502649
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also makes some weird cases less confusing. For instance, `import nixpkgs { crossSystem = { system = builtins.currentSystem; isStatic = true; }` would be expected to provide static stdenv, but it actually doesn't.

My intent would just be to fix it so it does. I still fail to see why we need to architect this differently than we do with all the other variations. Also isn't `stdenv.hostPlatform != stdenv.buildPlatform` the norm anyways, unless one happens to also use `musl natively?
