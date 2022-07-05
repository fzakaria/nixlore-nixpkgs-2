From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkdeveloptool: unstable-2021-02-03 -> unstable-2021-04-08
Date: Tue, 05 Jul 2022 01:34:03 +0000
Message-ID: <177596.rc913321553@nixpkgs.nixlore.dev>
In-Reply-To: <177596.rc913313527@nixpkgs.nixlore.dev>
References: <177596@nixpkgs.nixlore.dev> <177596.rc913313527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177596#discussion_r913321553
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rkdeveloptool/default.nix b/pkgs/misc/rkdeveloptool/default.nix
> @@ -2,21 +2,21 @@
> [...]
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>  
>    buildInputs = [ libusb1 ];
>  
>    # main.cpp:1568:36: error: '%s' directive output may be truncated writing up to 557 bytes into a region of size 5
> -  CPPFLAGS = "-Wno-error=format-truncation";
> +  CPPFLAGS = lib.optional stdenv.cc.isGNU ["-Wno-error=format-truncation"];

Either that, or use `optionals`, which does take a list. Don't think we have a consensus as to what to use where, so use what feels best. (Consider things such as if more flags could potentially be added here in the future.)
