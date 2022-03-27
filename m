From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: honor pulseaudioSupport
Date: Sun, 27 Mar 2022 12:58:39 +0000
Message-ID: <161017.rc835904014@nixpkgs.nixlore.dev>
In-Reply-To: <161017.patch.78d6246100d6@nixpkgs.nixlore.dev>
References: <161017@nixpkgs.nixlore.dev> <161017.patch.78d6246100d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161017#discussion_r835904014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -149,7 +152,7 @@ stdenv.mkDerivation rec {
>        (ifMinVer "2.2" (enableFeature openglSupport "opengl"))
>        (ifMinVer "4.2" (enableFeature libmfxSupport "libmfx"))
>        (ifMinVer "4.2" (enableFeature libaomSupport "libaom"))
> -      (disDarwinOrArmFix (ifMinVer "0.9" "--enable-libpulse") "0.9" "--disable-libpulse")
> +      (disDarwinOrArmFix (ifMinVer "0.9" (if pulseaudioSupport then "--enable-libpulse" else "")) "0.9" "--disable-libpulse")

```suggestion
      (disDarwinOrArmFix (ifMinVer "0.9" (lib.optionalString pulseaudioSupport "--enable-libpulse")) "0.9" "--disable-libpulse")
```
