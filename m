From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5: init at 5.0
Date: Fri, 21 Jan 2022 00:16:00 +0000
Message-ID: <155484.rc789247024@nixpkgs.nixlore.dev>
In-Reply-To: <155484.rc789238198@nixpkgs.nixlore.dev>
References: <155484@nixpkgs.nixlore.dev> <155484.rc789238198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155484#discussion_r789247024
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -121,7 +123,7 @@ stdenv.mkDerivation rec {
>        (ifMinVer "0.6" "--enable-avdevice")
>        "--enable-avfilter"
>        (ifMinVer "0.6" "--enable-avformat")
> -      (ifMinVer "1.0" "--enable-avresample")
> +      (ifMinVer "1.0" (ifMaxVer "4.4" "--enable-avresample"))

if this an exclusive bounds check, then you probably want 
```suggestion
      (ifMinVer "1.0" (ifMaxVer "5.0" "--enable-avresample"))
```
