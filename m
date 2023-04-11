From: "aravindgopall" <aravindgopall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: support for mac
Date: Tue, 11 Apr 2023 16:01:23 +0000
Message-ID: <225008.rc1163036873@nixpkgs.nixlore.dev>
In-Reply-To: <225008.rc1160862280@nixpkgs.nixlore.dev>
References: <225008@nixpkgs.nixlore.dev> <225008.rc1160862280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225008#discussion_r1163036873
X-GitHub-Login: aravindgopall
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

yeah. seems only `buildPhase = cmake .` is enough. Updating the PR.
