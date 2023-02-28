From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: enable swift support
Date: Tue, 28 Feb 2023 03:20:15 +0000
Message-ID: <214944.rc1119535098@nixpkgs.nixlore.dev>
In-Reply-To: <214944.rc1119142414@nixpkgs.nixlore.dev>
References: <214944@nixpkgs.nixlore.dev> <214944.rc1119142414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214944#discussion_r1119535098
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -99,6 +99,11 @@ in stdenv.mkDerivation (self: {
>  
>    NIX_LDFLAGS = lib.optionalString x11Support "-lX11 -lXext ";
>  
> +  preConfigure = lib.optionalString swiftSupport ''
> +    # Ensure we reference 'lib' (not 'out') of Swift.
> +    export SWIFT_LIB_DYNAMIC=${swift.swift.lib}/lib/swift/macosx

Squash into f0a6216eebb3a6693b111e2927e10f520f6c479a
