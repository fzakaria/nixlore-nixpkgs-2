From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Fri, 08 Apr 2022 14:29:53 +0000
Message-ID: <167670.c1092924224@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#issuecomment-1092924224
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is pretty cool.
> 
> Interface wise i think it might be nicer to use and it seems like nothing speaks against doing it like this maybe?
> 
> ```nix
> incrementalDrv = pkgs.buildIncremental drv;
> ```
> 
> this could be done by implementing `build-incremental.nix` like this:
> 
> ```nix
> { pkgs }:
> let
>   prepareIncrementalBuild = drv: ...;
>   mkIncrementalBuild = drv: ...;
> 
> in
> 
> drv: previousArtifacts:
> 
> mkIncrementalBuild (prepareIncrementalBuild drv) previousArtifacts
> ```
> 
> The tests would look slightly different but would show the same thing.

You can not handle it that way, because there is no possibility to detect an earlier build automaticly, as nix is lacking the corresponding Support.
