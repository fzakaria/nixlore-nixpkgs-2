From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 08 Jan 2022 15:48:00 +0000
Message-ID: <140774.c1008033897@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008033897
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking at this today and I've got a patch that prevents cabal creating the problematic `Path` symbols above.  GHC built fine and I can confirm this fixes the build for `ghcid`.  However the following packages couldn't be built:

  * `niv` - This fails on building `crypto-api-tests` as it has a `data-files` directive in the cabal file. Since we've removed the generation of `getDataDir`, this causes a compilation failure with `getDataFileName`.
  * `ormolu` - This fails on building `happy` for the same reason above. In this case, it's when `happy` is trying to emit a template.

While this does fix the build for `ghcid`, it does break the build for other packages.  The only other thing that I could think of doing is creating a dummy value for `getDataDir` so that it does exist, but will fail when it's actually used.
