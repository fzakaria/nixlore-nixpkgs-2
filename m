From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.002 -> 5.006
Date: Tue, 07 Feb 2023 02:16:02 +0000
Message-ID: <214958.rc1098105135@nixpkgs.nixlore.dev>
In-Reply-To: <214958.rc1097999275@nixpkgs.nixlore.dev>
References: <214958@nixpkgs.nixlore.dev> <214958.rc1097999275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214958#discussion_r1098105135
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -1,37 +1,31 @@
> [...]
> -    hash = "sha256-RNoKAEF7zl+WqqbxGP/VvdQqQP8VI3hoQku3b/g0XpU=";
> +    hash = "sha256-PA8hbE6XECapuaO5YcgEodOoxSDqpMucdijJBBb7fZg=";
>    };
>  
>    enableParallelBuilding = true;
>    buildInputs = [ perl ];
> -  nativeBuildInputs = [ flex bison python3 autoconf ];
> +  nativeBuildInputs = [ flex bison python3 autoconf help2man git ];

Fixed. `git` is used to detect version, but seems it fallbacks safely when no git is found.
