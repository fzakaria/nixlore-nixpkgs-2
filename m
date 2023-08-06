From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] LASzip: fix dylib names for darwin and so on
Date: Sun, 06 Aug 2023 13:49:23 +0000
Message-ID: <246974.rc1285221788@nixpkgs.nixlore.dev>
In-Reply-To: <246974.patch.20a9422c03c7@nixpkgs.nixlore.dev>
References: <246974@nixpkgs.nixlore.dev> <246974.patch.20a9422c03c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246974#discussion_r1285221788
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
> @@ -1,48 +1,44 @@
> [...]
>      owner = "tmontaigu";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-ujKoUm2Btu25T7ZrSGqjRc3NR1qqsQU8OwHQDSx8grY=";
> +    hash = "sha256-MiPzL9TDCf1xnCv7apwdfcpkFnBRi4PO/atTQxqL8cw=";
>    };
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isLinux "-std=c++17";

This should probably be `stdenv.cc.isGNU` rather than `stdenv.isLinux` - it's about the compiler being gcc rather than what kernel it's running on.
