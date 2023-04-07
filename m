From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: support for mac
Date: Fri, 07 Apr 2023 17:52:19 +0000
Message-ID: <225008.rc1160862280@nixpkgs.nixlore.dev>
In-Reply-To: <225008.patch.8ca6b762bf60@nixpkgs.nixlore.dev>
References: <225008@nixpkgs.nixlore.dev> <225008.patch.8ca6b762bf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225008#discussion_r1160862280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
> @@ -1,25 +1,25 @@
> [...]
>  
> -  buildPhase = "LUA_PATH=${lua} bjam release";
> +  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out/usr/ .";
> +
> +  buildPhase = "make";
>  
> -  installPhase = "LUA_PATH=${lua} bjam --prefix=$out release install";
> +  installPhase = "make install";

Both those should also be done by cmake setup hook
