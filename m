From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add changelog argument to Haskell generic-builder.nix
Date: Fri, 09 Apr 2021 15:36:34 +0000
Message-ID: <118911.c816769091@nixpkgs.nixlore.dev>
In-Reply-To: <118911@nixpkgs.nixlore.dev>
References: <118911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118911#issuecomment-816769091
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sanity check to make sure this doesn't break other packages:

@ofborg build haskellPackages.lens haskellPackages.conduit

Sanity check to make sure that spago doesn't break:

@ofborg build spago

---------------------

I've confirmed that this doesn't change the hash for other Haskell packages.

This is on the commit b72ac04 from this PR:

```console
$ nix-build -A haskellPackages.lens
/nix/store/pcgmrjxzgicqkgxl78l9c33ycyaw15hf-lens-4.19.2
```

This is on the current `haskell-updates` branch (commit 47643b5acbecf):

```console
$ nix-build -A haskellPackages.lens
/nix/store/pcgmrjxzgicqkgxl78l9c33ycyaw15hf-lens-4.19.2
```
