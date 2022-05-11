From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Wed, 11 May 2022 18:51:31 +0000
Message-ID: <171863.c1124175546@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1124175546
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder, is there any way to not have to do _either_ add a package to the list to easily override the mainProgram, or look if it's already overriden and having to add it there?
> 
> Would be really nice to not have that weird split between packages that are in the overrides and aren't.

One way to do this would be to compose overlays like they do with `haskellPackages`, and have `default.nix` be a small file that composes two overlays `overrides.nix` which would contain the overrides that are currently in `default.nix`, and `main-program-overrides.nix` that was just used to add `meta.mainProgram` to packages.
