From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: support for mac
Date: Fri, 07 Apr 2023 11:18:33 +0000
Message-ID: <225008.rc1160635840@nixpkgs.nixlore.dev>
In-Reply-To: <225008.patch.8ca6b762bf60@nixpkgs.nixlore.dev>
References: <225008@nixpkgs.nixlore.dev> <225008.patch.8ca6b762bf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225008#discussion_r1160635840
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
> @@ -1,25 +1,25 @@
> [...]
>  
>    propagatedBuildInputs = [ lua ];
>  
> -  buildPhase = "LUA_PATH=${lua} bjam release";
> +  buildPhase = "LUA_PATH=${lua} cmake .";
>  
> -  installPhase = "LUA_PATH=${lua} bjam --prefix=$out release install";
> +#  installPhase = "LUA_PATH=${lua} bjam --prefix=$out release install";

Any reason to keep the commented out `installPhase` here?
