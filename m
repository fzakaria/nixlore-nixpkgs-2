From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: add gst-plugins-bad, gst-plugins-rs
Date: Wed, 24 May 2023 18:46:55 +0000
Message-ID: <231891.rc1204626543@nixpkgs.nixlore.dev>
In-Reply-To: <231891.rc1203137045@nixpkgs.nixlore.dev>
References: <231891@nixpkgs.nixlore.dev> <231891.rc1203137045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231891#discussion_r1204626543
X-GitHub-Login: SuperSandro2000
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

There is nothing else depending on gtkSupport, so I used glEnabled directly.
