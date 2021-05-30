From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.35.2 -> 3.35.5
Date: Sun, 30 May 2021 20:50:33 +0000
Message-ID: <124242.rc642126832@nixpkgs.nixlore.dev>
In-Reply-To: <124242.rc642109270@nixpkgs.nixlore.dev>
References: <124242@nixpkgs.nixlore.dev> <124242.rc642109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124242#discussion_r642126832
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -12,19 +12,23 @@ in
> [...]
>    };
>  
>    outputs = [ "bin" "dev" "out" ];
>    separateDebugInfo = stdenv.isLinux;
>  
>    buildInputs = [ zlib ] ++ optionals interactive [ readline ncurses ];
>  
> +  preConfigure = lib.optionalString (stdenv.isAarch64) ''

since this is going into staging, may as well apply the changes to all platforms.
