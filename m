From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvncserver: make systemd support optional
Date: Fri, 05 May 2023 22:31:55 +0000
Message-ID: <230053.rc1186538780@nixpkgs.nixlore.dev>
In-Reply-To: <230053.rc1185821237@nixpkgs.nixlore.dev>
References: <230053@nixpkgs.nixlore.dev> <230053.rc1185821237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230053#discussion_r1186538780
X-GitHub-Login: wegank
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

I still think it's common practice to put `flags` after `buildInput` blocks, and committers do check that, albeit undocumented. Other orders may be less obvious, regarding `preConfigure` and `flags`, for example.
