From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 03 Aug 2023 13:04:57 +0000
Message-ID: <222981.c1663949988@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#issuecomment-1663949988
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could fetch just `lib` using the tree hash:
> 
> ```
> [nixpkgs]$ gh pr checkout 222981
> 
> [nixpkgs]$ git rev-parse HEAD:lib
> 1bdcd7fc8a6a40b2e805bad759b36e64e911036b
> 
> [nixpkgs]$ curl -L https://github.com/NixOS/nixpkgs/archive/1bdcd7fc8a6a40b2e805bad759b36e64e911036b.tar.gz | tar -tz | grep fileset
> nixpkgs-1bdcd7fc8a6a40b2e805bad759b36e64e911036b/fileset.nix
> ```
> 
> ```nix
> let
>   inherit (import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/1bdcd7fc8a6a40b2e805bad759b36e64e911036b.tar.gz"))
>     fileset;
> in
>   ...
> ```

Awesome, thanks @roberth!
