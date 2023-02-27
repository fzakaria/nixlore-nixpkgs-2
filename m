From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: enable swift support
Date: Mon, 27 Feb 2023 18:35:03 +0000
Message-ID: <214944.rc1119142414@nixpkgs.nixlore.dev>
In-Reply-To: <214944.patch.8a28ae851dee@nixpkgs.nixlore.dev>
References: <214944@nixpkgs.nixlore.dev> <214944.patch.8a28ae851dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214944#discussion_r1119142414
X-GitHub-Login: Atemu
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

```suggestion
    export SWIFT_LIB_DYNAMIC=${lib.getLib swift.swift}/lib/swift/macosx
```
