From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Thu, 16 Feb 2023 19:58:19 +0000
Message-ID: <197979.rc1108963513@nixpkgs.nixlore.dev>
In-Reply-To: <197979@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1108963513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -367,6 +369,7 @@ stdenv.mkDerivation rec {
>      #(enableFeature (libnut != null) "libnut")
>      (enableFeature (libopenmpt != null) "libopenmpt")
>      (enableFeature (libopus != null) "libopus")
> +    (if versionAtLeast version "5.0" && libplacebo != null && vulkan-headers != null then "--enable-libplacebo" else null)

```suggestion
    (lib.optionalString (versionAtLeast version "5.0" && withLibplacebo) "--enable-libplacebo")
```
