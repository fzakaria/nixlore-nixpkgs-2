From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird: refactor
Date: Sat, 10 Sep 2022 18:22:01 +0000
Message-ID: <189495.rc967686923@nixpkgs.nixlore.dev>
In-Reply-To: <189495.rc967682840@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev> <189495.rc967682840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495#discussion_r967686923
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22660,7 +22660,10 @@ with pkgs;
>  
>    felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
>  
> -  inherit (callPackages ../servers/firebird { }) firebird_4 firebird_3 firebird_2_5 firebird;
> +  firebird_2_5 = callPackage ../servers/firebird/2_5.nix { };
> +  firebird_3 = callPackage ../servers/firebird/3.nix { };
> +  firebird_4 = callPackage ../servers/firebird/4.nix { };
> +  firebird = firebird_4;

hydra build is already disabled for 2_5 and 3. legacy applications use it. I'd prefer to leave this as it is.
Firebird is used for closed source windows applications. Versions should match. Specially in ERPs.

Right now I could only manage to make 2.5 version work.
