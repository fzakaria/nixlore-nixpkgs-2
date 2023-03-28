From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 28 Mar 2023 16:21:46 +0000
Message-ID: <209870.rc1150872985@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1130635982@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1130635982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1150872985
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -319,14 +319,19 @@ stdenv.mkDerivation {
> [...]
>  
>        # Pull in 'cc.out' target to get 'libstdc++fs.a'. It should be in
>        # 'cc.lib'. But it's a gcc package bug.
>        # TODO(trofi): remove once gcc is fixed to move libraries to .lib output.
>        echo "-L${gccForLibs}/${optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}"}/lib" >> $out/nix-support/cc-ldflags
>      ''
> +    # this ensures that when clang passes -lgcc_s to lld (as it does
> +    # when building e.g. firefox), lld is able to find libgcc_s.so

Follow-up on this?
