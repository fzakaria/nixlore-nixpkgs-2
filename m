From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:19:19 +0000
Message-ID: <254359.rc1320730553@nixpkgs.nixlore.dev>
In-Reply-To: <254359@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#discussion_r1320730553
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5670,6 +5670,8 @@ with pkgs;
>  
>    hopper = qt5.callPackage ../development/tools/analysis/hopper { };
>  
> +  howdy = callPackage ../tools/system/howdy { };

New packages are recommended to follow [RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md). To do this, move `pkgs/tools/system/howdy/default.nix` to `pkgs/by-name/ho/howdy/package.nix` and delete this line.
