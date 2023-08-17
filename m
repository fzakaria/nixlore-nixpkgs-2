From: "Niki4tap" <Niki4tap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Thu, 17 Aug 2023 10:05:33 +0000
Message-ID: <249641.c1682005184@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1682005184
X-GitHub-Login: Niki4tap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your quick reply, I think I understand what happened now, though if that's the intended behavior, can I somehow force `nix repl` to always evaluate it even if it is already there? As far as I understand this confusion should never happen in real derivations since nix does force evaluate it if it is wrapped in another derivation (like with dwm in reproducer).

And another question is, this might be a bit of a reach though, can other fetchers that wrap `fetchurl` use name prefixes/suffixes so this issue does not happen at all? Again, as far as I understand, changing the name of the output file, changes the path, and so if `fetchpatch` output would contain a suffix like `fetchpatch-...`, nix wouldn't look at the `fetchurl` or `nix-prefetch-url` outputs anymore and would always output the correct information.

Lastly, I'm not sure about this since I didn't look that thoroughly, but is there any documentation about this behavior?
