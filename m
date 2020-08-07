From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Fri, 07 Aug 2020 22:21:30 +0000
Message-ID: <94891.rc467310631@nixpkgs.nixlore.dev>
In-Reply-To: <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467310631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/default.nix b/pkgs/development/tools/haskell/dconf2nix/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  libraryHaskellDepends = [
> +    base containers optparse-applicative parsec text
> +  ];
> +  executableHaskellDepends = [ base ];
> +  homepage = "https://github.com/gvolpe/dconf2nix";
> +  description = "Convert dconf files to Nix, as expected by Home Manager";
> +  license     = stdenv.lib.licenses.asl20;
> +  maintainers = with stdenv.lib.maintainers; [ gvolpe ];

personal preference, since lib is so common
```suggestion
  license     = lib.licenses.asl20;
  maintainers = with lib.maintainers; [ gvolpe ];
```
