From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: cross: updateAutotoolsGnuConfigScriptsHook unconditionally
Date: Sat, 19 Aug 2023 21:58:58 +0000
Message-ID: <249071.c1685119465@nixpkgs.nixlore.dev>
In-Reply-To: <249071@nixpkgs.nixlore.dev>
References: <249071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249071#issuecomment-1685119465
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only remaining concern is that `setup.sh` tries to be clever and filter out any `nativeBuildInputs` that can't be executed on the `buildPlatform`.

In spite of the fact that it's a shell script, Nix believes that `gnu-config` has a meaningful execution platform associated with it.  So it should get ignored at some point if you build a new `stdenv` with a different `buildPlatform`.

But I'm having a hard time making this happen.

I need to read `findInputs()` more closely.  Grr, I wish we weren't doing this stuff in `bash` scripts...
