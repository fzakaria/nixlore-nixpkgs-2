From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvncserver: make systemd support optional
Date: Fri, 05 May 2023 08:22:03 +0000
Message-ID: <230053.rc1185823201@nixpkgs.nixlore.dev>
In-Reply-To: <230053.rc1185821237@nixpkgs.nixlore.dev>
References: <230053@nixpkgs.nixlore.dev> <230053.rc1185821237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230053#discussion_r1185823201
X-GitHub-Login: hmenke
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

I've grepped through nixpkgs before writing this and found that most put this either directly before or after `nativeBuildInputs`, but I can of course move it around. It's just not clear to me what is the convention.
