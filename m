From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross: regression with armv7 pkgsStatic (error: C compiler cannot create executables)
Date: Sun, 07 Mar 2021 02:26:40 +0000
Message-ID: <114953.c792174296@nixpkgs.nixlore.dev>
In-Reply-To: <114953@nixpkgs.nixlore.dev>
References: <114953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114953#issuecomment-792174296
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though it is not the way it's done currently. The flag logic is in stdenv. I'm not interested into having to refactor something I don't really understand in depth, to get things back to a working state.

https://github.com/NixOS/nixpkgs/blob/a6840c55c2e26075adae7a4a2ef4fa947f1d01b5/pkgs/stdenv/generic/make-derivation.nix#L108

I see that there's already a conditional for musl to add pie, why not fix it there? After all, it's there that it's being globally added.

https://github.com/NixOS/nixpkgs/blob/a6840c55c2e26075adae7a4a2ef4fa947f1d01b5/pkgs/stdenv/generic/make-derivation.nix#L109-L111
