From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Tue, 27 Sep 2022 23:04:06 +0000
Message-ID: <192886.c1260161288@nixpkgs.nixlore.dev>
In-Reply-To: <192886@nixpkgs.nixlore.dev>
References: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886#issuecomment-1260161288
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that solution with `nix-env -i` would still require a rebuild when your channels updated and a dependency changed.

Another way would be to directly call `nix-build` on the derivation's store path to create a symlink somewhere you won't disturb it. Like `nix-build /nix/store/pi5d4a2kr7f0lmbkdaz18cgbaxs9nflb-Mathematica_13.1.0_BNDL_LINUX.sh.drv -o ~/files/installers/mathematica-link`. Then the GC will see that root and avoid deleting it.

I've thought before about the utility of making these sorts of things runtime dependencies so they are always kept around but that's a lot of baggage in some cases (I use software which has a 74GB installer I have to add to the store, it's so big `nix-store --add-fixed` doesn't even work) and there are workarounds for people who really want it. I wonder if instructions on the above could be added to the default `requireFile` prompt.
