From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 20:42:16 +0000
Message-ID: <116365.rc623384297@nixpkgs.nixlore.dev>
In-Reply-To: <116365.patch.00d2e243952d@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.patch.00d2e243952d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623384297
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eclib/default.nix b/pkgs/development/libraries/eclib/default.nix
> @@ -14,7 +14,7 @@ assert withFlint -> flint != null;
>  
>  stdenv.mkDerivation rec {
>    pname = "eclib";
> -  version = "20210223"; # upgrade might break the sage interface
> +  version = "20190909"; # upgrade might break the sage interface

I think a comment that explains the reason for the outdated version would have been useful. It could prevent "accidental" updates in the future.

@collares since you [have](https://github.com/NixOS/nixpkgs/commit/ef615b5a61c049317da5ed5637e4561b224dd66d) [done](https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-821884448) most of the work for the update already it might be a good idea to create an upstream ticket. That way others could benefit from the update and we wouldn't have to pin the version. The sage contribution culture is pretty collaborative, so they would probably appreciate a ticket even if you don't include the "sage-the-distribution" specific changes. Those are a bit difficult to test on nixos. Somebody else might pick it up. What do you think?
