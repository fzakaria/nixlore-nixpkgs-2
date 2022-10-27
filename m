From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Thu, 27 Oct 2022 06:10:02 +0000
Message-ID: <197979.rc1006436504@nixpkgs.nixlore.dev>
In-Reply-To: <197979.rc1006220858@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev> <197979.rc1006220858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1006436504
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -365,6 +369,7 @@ stdenv.mkDerivation rec {
>      (enableFeature (libmysofa != null) "libmysofa")
>      #(enableFeature (libnut != null) "libnut")
>      (enableFeature (libopus != null) "libopus")
> +    (lib.optional (minVer "5.0" version && libplacebo != null && vulkan-headers != null) "--enable-libplacebo")

The null checks shouldn't be needed, I think.
