From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: fix cpu impurity
Date: Wed, 26 Oct 2022 11:27:29 +0000
Message-ID: <197046.rc1005557004@nixpkgs.nixlore.dev>
In-Reply-To: <197046.patch.6674d1f42002@nixpkgs.nixlore.dev>
References: <197046@nixpkgs.nixlore.dev> <197046.patch.6674d1f42002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197046#discussion_r1005557004
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
>  
>    PREFIX = placeholder "out";
>  
> +  # Avoid CPU feature impurity, see https://github.com/NixOS/nixpkgs/issues/169461
> +  ZIG_FLAGS = "-Drelease-safe -Dcpu=baseline";

Why is release-safe required, instead of just setting the CPU to baseline?

Or is that not required to fix this issue, but just to enable optimizations (which I guess aren't enabled when not setting this flag due to ncdu's build script)?
