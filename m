From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Fri, 17 Feb 2023 08:00:19 +0000
Message-ID: <197979.rc1109409758@nixpkgs.nixlore.dev>
In-Reply-To: <197979.patch.59d2de73ede2@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev> <197979.patch.59d2de73ede2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1109409758
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -457,6 +460,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withModplug "libmodplug")
>      (enableFeature withMysofa "libmysofa")
>      (enableFeature withOpus "libopus")
> +    (optionalString (versionAtLeast version "5.0" && withLibplacebo) "--enable-libplacebo")

Versions < 5 can't consume the flag I take it?
