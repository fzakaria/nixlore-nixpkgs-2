From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gst_all_1.gst-plugins-rs: add temporary fix for cargo-c test issue
Date: Sun, 25 Jun 2023 16:03:48 +0000
Message-ID: <239681.rc1241228098@nixpkgs.nixlore.dev>
In-Reply-To: <239681.rc1241090763@nixpkgs.nixlore.dev>
References: <239681@nixpkgs.nixlore.dev> <239681.rc1241090763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239681#discussion_r1241228098
X-GitHub-Login: lilyinstarlight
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

Like other usages within nixpkgs or other usages within the same derivation?

If you have a suggestion, I don't particularly mind changing how this is done if the result is the same
