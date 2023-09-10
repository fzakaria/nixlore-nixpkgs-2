From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sun, 10 Sep 2023 12:21:41 +0000
Message-ID: <225601.rc1320760009@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc1320741506@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc1320741506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r1320760009
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -1,695 +1,434 @@
>  { config, lib, pkgs, ... }:
>  
>  with lib;

I think this change is justified when multiple attrsets are imported globally, but in this case `lib` is the only one.

[From the same discussion:](https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1381792638)

> ...
> with lib in modules is a bit harder. Having it span over the entire file is not ideal but I understand why people are doing it because lib is used a lot in modules. Keeping it for options or functions locally which use a lot of lib is totally fine to me especially if it is more than 2 or 3 occurrences.
> 
> Inheriting function from lib near the top of a file is more busy work for me and not improving much. Why do I need to keep track which functions from lib are used? Why do I need to scroll up and manually update the list? Why not just use with lib or write lib. before the function?
> Those lines are often not updated when the usage of a function is removed and it is also hard to review by eye.
> ...
