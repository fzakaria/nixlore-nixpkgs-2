From: "aravindgopall" <aravindgopall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: support for mac
Date: Tue, 11 Apr 2023 16:00:29 +0000
Message-ID: <225008.rc1163035803@nixpkgs.nixlore.dev>
In-Reply-To: <225008.rc1160862175@nixpkgs.nixlore.dev>
References: <225008@nixpkgs.nixlore.dev> <225008.rc1160862175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225008#discussion_r1163035803
X-GitHub-Login: aravindgopall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
> @@ -1,25 +1,25 @@
> [...]
> -
> -  buildInputs = [ boost-build lua boost ];
> +  buildInputs = [ boost-build lua boost cmake gnumake ];
>  
>    propagatedBuildInputs = [ lua ];
>  
> -  buildPhase = "LUA_PATH=${lua} bjam release";
> +  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out/usr/ .";

Removing it. Thanks
