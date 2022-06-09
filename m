From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 08:33:48 +0000
Message-ID: <176998.c1150833374@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150833374
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two other random things:

- If you add `purescript` somewhere in https://github.com/NixOS/nixpkgs/blob/879bd403a0a6203c18d40e04c7083913ad568534/pkgs/top-level/release-haskell.nix#L157-L160, we'll get notifications when the `purescript` build breaks for whatever reason.
- With this PR, `purescript` is now a completely separate package.  You can't easily obtain it from `haskellPackages` or `haskell.packages.ghc8107` or wherever.  This means that purescript can't easily be used as a Haskell library dependency for another Haskell package (like `purenix` for example).  I don't think this should be a reason to block this PR, since the current `purescript` derivation of course can't be used like this either.  But it is somewhat unfortunate that despite building from source, we still can't use it within the normal package set.
