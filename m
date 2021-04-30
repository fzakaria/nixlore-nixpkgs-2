From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.stack ghci linking fails with missing symbol _dl_fatal_printf
Date: Fri, 30 Apr 2021 02:29:39 +0000
Message-ID: <118693.c829753503@nixpkgs.nixlore.dev>
In-Reply-To: <118693@nixpkgs.nixlore.dev>
References: <118693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118693#issuecomment-829753503
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple things here:

- If you want to use `stack` from Nixpkgs, I'd generally suggest you use the `--nix` flag with `stack`.  The command `nix-shell -p stack --pure --command "stack --nix ghci"` works for me in the docker setup as described above.
- `stack --nix` internally runs `nix-shell`.  You can confirm this by running `stack --nix --verbose ghci`.  In general, you don't want to run `stack` within `nix-shell`, but you let `stack` internally execute `nix-shell`.
- Because you don't explicitly call `stack` from within a `nix-shell`, you generally install `stack` globally.  In your example above, you could do something like `nix-env -iA nixpkgs.stack`.
- If you've installed stack globally from Nixpkgs (with `nix-env`?), then running `stack --nix ghci` should work.  In this scenario, `stack` will download `ghc` from Nixpkgs.  This is generally what you'd expect?  Without the `--nix` flag, `stack` _won't_ download GHC from Nixpkgs, but instead download a GHC binary that is compatible with Ubuntu.
- If you really _actually don't_ want to have stack pull GHC from Nixpkgs (which means that you shouldn't use the `--nix` flag), then I'd suggest not getting stack from Nixpkgs, but just downloading a binary of `stack` compatible with Ubuntu.

-------------------------------------------------

As for the actual problem you're seeing, here is what I think happened:

You ran `stack ghci` (note without `--nix`) from within a `nix-shell`.  This causes `stack` to download an Ubuntu-compatible GHC binary, and try to install it.  However, `nix-shell` sets various environment variables, causing this process to not work correctly.

Instead, if you were to install `stack` from Nixpkgs globally (with `nix-env`?), and run `stack ghci`, then `stack` would still download an Ubuntu-compatible GHC and try to install it.  You wouldn't be running in a `nix-shell` at this point, so Stack's GHC installation process would run correctly.  `stack ghci` would work fine.  (I actually tried this locally and it seemed to work.  Although be aware that you might have to blow away `~/.stack` if it gets in a weird state.)
