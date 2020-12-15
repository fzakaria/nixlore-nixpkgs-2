From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: only build the executable
Date: Tue, 15 Dec 2020 15:36:29 +0000
Message-ID: <106906.c745371441@nixpkgs.nixlore.dev>
In-Reply-To: <106906@nixpkgs.nixlore.dev>
References: <106906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106906#issuecomment-745371441
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, hey! Thanks for this change, but this PR broke rebuild on my system, because the `niv` binary is not in the resulting package. I use niv in a script which checks the existence of binaries at nixos-rebuild time. 

```
/nix/store/c3p0a7k0pj34d8swq5k1ghm7lasylfmf-niv-0.2.18/bin: getDirectoryContents:openDirStream: does not exist (No such file or directory)
```

The issue is that you dropped the `.bin`. The changed line should probably to be:
```
niv = lib.getBin (haskell.lib.justStaticExecutables haskellPackages.niv);
```
