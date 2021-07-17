From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pythran: 0.9.8post3 -> 0.9.12
Date: Sat, 17 Jul 2021 16:44:54 +0000
Message-ID: <130464.rc671718344@nixpkgs.nixlore.dev>
In-Reply-To: <130464.patch.1d505e490625@nixpkgs.nixlore.dev>
References: <130464@nixpkgs.nixlore.dev> <130464.patch.1d505e490625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130464#discussion_r671718344
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
> @@ -12,19 +13,31 @@
> [...]
> -    sha256 = "sha256-GCWjJlf7zpFzELR6wTF8FoJzJ3F/WdT1hHjY5A5h/+4=";
> +    sha256 = "sha256-lQbVq4K/Q8RzlFhE+l3HPCmUGmauXawcKe31kfbUHsI=";
>    };
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./0001-hardcode-path-to-libgomp.patch;
> +      gomp = "${stdenv.cc.cc.lib}/lib/libgomp${stdenv.hostPlatform.extensions.sharedLibrary}";

maybe not correct for cross?
