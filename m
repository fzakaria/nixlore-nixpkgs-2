From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gst_all_1.gst-plugins-rs: add temporary fix for cargo-c test issue
Date: Sun, 25 Jun 2023 08:33:31 +0000
Message-ID: <239681.rc1241090763@nixpkgs.nixlore.dev>
In-Reply-To: <239681.patch.42e6f4ca71f5@nixpkgs.nixlore.dev>
References: <239681@nixpkgs.nixlore.dev> <239681.patch.42e6f4ca71f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239681#discussion_r1241090763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -165,7 +166,16 @@ stdenv.mkDerivation rec {
>      pkg-config
>      rustc
>      cargo
> -    cargo-c
> +    (cargo-c.overrideAttrs (oldAttrs: {

Patching Inline like this has a chance to miss other usages of the package which wouldn't be ideal.
