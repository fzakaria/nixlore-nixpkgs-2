From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkdeveloptool: unstable-2021-02-03 -> unstable-2021-04-08
Date: Tue, 05 Jul 2022 01:04:16 +0000
Message-ID: <177596.rc913313527@nixpkgs.nixlore.dev>
In-Reply-To: <177596.patch.dabb6c36465b@nixpkgs.nixlore.dev>
References: <177596@nixpkgs.nixlore.dev> <177596.patch.dabb6c36465b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177596#discussion_r913313527
X-GitHub-Login: lopsided98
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

```suggestion
  CPPFLAGS = lib.optional stdenv.cc.isGNU "-Wno-error=format-truncation";
```
`optional` should have a single value as argument, not a list.
