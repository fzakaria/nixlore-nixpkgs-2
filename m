From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Tue, 25 May 2021 06:23:05 +0000
Message-ID: <123682.c847575982@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#issuecomment-847575982
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> staticHaskellPackages is failing when building on Darwin: https://hydra.nixos.org/build/143481342. I guess this is to be expected? Are static builds even supposed to work on Darwin? @sternenseemann @rnhmjoj

From the discussion in https://github.com/NixOS/nixpkgs/issues/43795 it seems it should work to some extent: the libc can't be statically linked but the rest of the dependencies could be. The problem here is not haskell but libiconv which fails to build statically. Anyway, I couldn't possibly work on this because I have no access to any darwin machine.
