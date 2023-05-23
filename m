From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: add gst-plugins-bad, gst-plugins-rs
Date: Tue, 23 May 2023 23:13:38 +0000
Message-ID: <231891.rc1203137045@nixpkgs.nixlore.dev>
In-Reply-To: <231891.patch.34cdc0a9f9c0@nixpkgs.nixlore.dev>
References: <231891@nixpkgs.nixlore.dev> <231891.patch.34cdc0a9f9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231891#discussion_r1203137045
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -101,7 +102,7 @@ let
>        "reqwest" # tests hang on darwin
>        "threadshare" # tests cannot bind to localhost on darwin
>        "webp" # not supported on darwin (upstream crate issue)
> -    ] ++ lib.optionals (stdenv.isDarwin && !stdenv.isAarch64) [
> +    ] ++ lib.optionals ((stdenv.isDarwin && !stdenv.isAarch64) || !gtkSupport) [

Can you just make this `!gtkSupport` and then adjust the default value for `gtkSupport` to be `gst-plugins-base.glEnabled`?
