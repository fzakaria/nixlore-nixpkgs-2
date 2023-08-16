From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: cross: updateAutotoolsGnuConfigScriptsHook unconditionally
Date: Wed, 16 Aug 2023 02:43:16 +0000
Message-ID: <249071.c1679881202@nixpkgs.nixlore.dev>
In-Reply-To: <249071@nixpkgs.nixlore.dev>
References: <249071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249071#issuecomment-1679881202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you saying it already is an unconditional extra dep in the native bootstrap?

Not quite.  See 3b8e3c1f3de24.  It is a dependency of native `stdenv`, and therefore changes to it cause everything everywhere to rebuild.  However it is only a *direct* dependency (i.e. hooks applied) of those packages which are part of `stdenv` itself.

The point of my comment above was that this PR will not increase the number of rebuilds caused by future `gnu-config` version bumps.
