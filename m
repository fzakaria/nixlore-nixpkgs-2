From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Tue, 03 Aug 2021 09:52:41 +0000
Message-ID: <120577.rc681611422@nixpkgs.nixlore.dev>
In-Reply-To: <120577.patch.065a8102c986@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev> <120577.patch.065a8102c986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#discussion_r681611422
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -94,6 +95,7 @@ stdenv.mkDerivation rec {
>      # Build flags
>        "--enable-shared"
>        (ifMinVer "0.6" "--enable-pic")
> +      (enableFeature (srt != null) "libsrt")

This breaks build of `ffmpeg_3`.
```suggestion
      (ifMinVer "4.0" (enableFeature (srt != null) "libsrt"))
```
