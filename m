From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvncserver: make systemd support optional
Date: Sat, 06 May 2023 11:54:31 +0000
Message-ID: <230053.rc1186686469@nixpkgs.nixlore.dev>
In-Reply-To: <230053.rc1185821237@nixpkgs.nixlore.dev>
References: <230053@nixpkgs.nixlore.dev> <230053.rc1185821237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230053#discussion_r1186686469
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvncserver/default.nix b/pkgs/development/libraries/libvncserver/default.nix
> @@ -29,12 +30,16 @@ stdenv.mkDerivation rec {
>      cmake
>    ];
>  
> +  cmakeFlags = [
> +    "-DWITH_SYSTEMD=${if withSystemd then "ON" else "OFF"}"
> +  ];
> +

I would not be confident that there is a clear order, but I think there is a preference that «similar» declarations stay together. (Where various kinds of inputs are similar, and flags have a different type in the right-hand side)
