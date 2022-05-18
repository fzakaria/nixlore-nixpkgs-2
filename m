From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pkgconfig: fix pkg-config not always being in PATH
Date: Wed, 18 May 2022 19:02:10 +0000
Message-ID: <171270.c1130396784@nixpkgs.nixlore.dev>
In-Reply-To: <171270@nixpkgs.nixlore.dev>
References: <171270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171270#issuecomment-1130396784
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `sageWithDoc`, probably because `sage-with-env` [modifies `PKG_CONFIG_PATH`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/sage/sage-env.nix#L102). I've verified that reverting this commit makes `sageWithDoc` build again.

My guess is that the [pkg-config wrapper script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh) (which is what `${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config` points to) treats `PKG_CONFIG_PATH`  differently now that pkg-config is no longer in propagatedNativeBuildInputs. See the `if` at line 17 in particular.

I haven't yet investigated if this can/should be fixed/worked around on the Sage side, but I will do it soon.
