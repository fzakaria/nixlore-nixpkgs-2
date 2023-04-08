From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Sat, 08 Apr 2023 01:06:00 +0000
Message-ID: <224152.rc1161039553@nixpkgs.nixlore.dev>
In-Reply-To: <224152.rc1161038933@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev> <224152.rc1161038933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#discussion_r1161039553
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -121,21 +124,20 @@ stdenv.mkDerivation rec {
> [...]
> -    "-Wno-format-security"
> -  ];
> -
>    cmakeFlags = [
>      "-Wno-dev"
>    ];
>  
> +  NIX_LDFLAGS = "-lX11";

Agree -- found a similar thing in testing but was trying to minimize scope of the patch to reduce complexity of future maintenance. Think it's better to move it to a patch or leave it as-is?
