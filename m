From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Wed, 26 Oct 2022 21:54:50 +0000
Message-ID: <197979.rc1006220858@nixpkgs.nixlore.dev>
In-Reply-To: <197979@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1006220858
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -365,6 +369,7 @@ stdenv.mkDerivation rec {
>      (enableFeature (libmysofa != null) "libmysofa")
>      #(enableFeature (libnut != null) "libnut")
>      (enableFeature (libopus != null) "libopus")
> +    (lib.optional (minVer "5.0" version && libplacebo != null && vulkan-headers != null) "--enable-libplacebo")

`enableFeature` wasn't viable here as it produces either `--disable-libplacebo` or `--enable-libplacebo` depending on the condition, meanwhile this feature flag does not exist at all before 5.0, making the configure script error out due to unknown flag.
