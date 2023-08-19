From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: cross: updateAutotoolsGnuConfigScriptsHook unconditionally
Date: Sat, 19 Aug 2023 21:48:17 +0000
Message-ID: <249071.c1685118103@nixpkgs.nixlore.dev>
In-Reply-To: <249071@nixpkgs.nixlore.dev>
References: <249071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249071#issuecomment-1685118103
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [3b8e3c1#diff-bf918d7f48f6a34a4a1acb33373dee717cff2c3f5503a7ca41d90e5f289faf1eR615](https://github.com/NixOS/nixpkgs/commit/3b8e3c1f3de24472dd6dbd1fcdb3912a067bd70c#diff-bf918d7f48f6a34a4a1acb33373dee717cff2c3f5503a7ca41d90e5f289faf1eR615) doesn't that line make it part of the final stdenv / used by anything which is built with that stdenv?

You're right.

I forgot that `stdenv` doesn't copy `stdenv.mkDerivation` doesn't prepend `defaultNativeBuildInputs` to the resulting `nativeBuildInputs`.  The additional dependencies are added in `bash`, not in Nix code.

I guess they are really *propagated* native build inputs, propagated from `stdenv`.
