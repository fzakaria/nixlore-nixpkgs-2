From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinocchio: 2.6.19 -> 2.6.20
Date: Thu, 10 Aug 2023 09:07:45 +0000
Message-ID: <248118.rc1289809194@nixpkgs.nixlore.dev>
In-Reply-To: <248118.rc1289675783@nixpkgs.nixlore.dev>
References: <248118@nixpkgs.nixlore.dev> <248118.rc1289675783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248118#discussion_r1289809194
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
> @@ -38,20 +39,31 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DBUILD_WITH_COLLISION_SUPPORT=ON"
> +  ] ++ lib.optionals (pythonSupport) [
> +    "-DBUILD_WITH_LIBPYTHON=ON"
> +  ] ++ lib.optionals (!pythonSupport) [
>      "-DBUILD_PYTHON_INTERFACE=OFF"
>    ];
>  
> +  doCheck = true;

Oh, wait, this is disabling tests on pinochio. Is this really what you intended ? I assumed it was for example-robot-data.
