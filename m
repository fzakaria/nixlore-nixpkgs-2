From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Sat, 08 Apr 2023 01:01:00 +0000
Message-ID: <224152.rc1161038933@nixpkgs.nixlore.dev>
In-Reply-To: <224152.patch.50424d0bd0c5@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev> <224152.patch.50424d0bd0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#discussion_r1161038933
X-GitHub-Login: lilyinstarlight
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

Can you clarify why this is needed?

This feels like it's an error in upstream's CMakeLists file or an unintended side-effect of ffmpeg.diff (or both honestly)
