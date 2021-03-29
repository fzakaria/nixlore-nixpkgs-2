From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tachyon: disable threading on aarch64 to avoid sage test hangs
Date: Mon, 29 Mar 2021 19:15:37 +0000
Message-ID: <117465.rc603548540@nixpkgs.nixlore.dev>
In-Reply-To: <117465.patch.7389afce90b3@nixpkgs.nixlore.dev>
References: <117465@nixpkgs.nixlore.dev> <117465.patch.7389afce90b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117465#discussion_r603548540
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tachyon/default.nix b/pkgs/development/libraries/tachyon/default.nix
> @@ -36,8 +36,8 @@ stdenv.mkDerivation rec {
>    '';
>    arch = if stdenv.hostPlatform.system == "x86_64-linux"   then "linux-64-thr"  else
>           if stdenv.hostPlatform.system == "i686-linux"     then "linux-thr"     else
> -         if stdenv.hostPlatform.system == "aarch64-linux"  then "linux-arm-thr" else
> -         if stdenv.hostPlatform.system == "armv7l-linux"   then "linux-arm-thr" else
> +         if stdenv.hostPlatform.system == "aarch64-linux"  then "linux-arm"     else

Please add a comment that explains why threading is disabled. You could just link to this thread. That might be helpful when somebody wants to work on the derivation in the future.
