From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Wed, 13 Jan 2021 10:57:06 +0000
Message-ID: <91825.c759372131@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#issuecomment-759372131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIU there are no separate -dev packages in the Nix universe.

The dev dependency is has .dev if there is one. buildInputs should be smart enough to choose that.

The hidapi header file is this ``/nix/store/hz6mghlv18dzfhn22dgll32jnzfly6sr-hidapi-0.10.1/include/hidapi/hidapi.h``

``./hidapi/hidapi/hidapi.h`` does not exist and may be a local header file. I think ``runVend = true;`` vendors those files.

Same with ``libsecp256k1/include/secp256k1.h``. The file in nix is ``/nix/store/yx1mgkm2x0ssfm20g10w4dd639gslksr-secp256k1-2020-08-16/include/secp256k1.h``.

You either need to change the includes or patch the includes.

> this is also not a very useful error message for a newcomer like me:

Nix 3.0 should improve this by a bit.

> nix-shell pkgs/applications/networking/bee/default.nix

You can't do this. Go into the root of your nixpkgs clone and run ``nix-build -A bee``.

> nix-shell -E 'with import <nixpkgs> { }; callPackage ./pkgs/applications/networking/bee/default.nix { }'

That opens a nix-shell in that environment. You need to run some function like genericPhase or so. Don't remember the actual name right now.

> sorry if i missed your answer on IRC

You should get a message if you missed something if I mentioned you and I normally don't write that much on IRC.
