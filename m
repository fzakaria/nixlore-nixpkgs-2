From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix cross
Date: Fri, 07 Apr 2023 11:48:36 +0000
Message-ID: <225119.rc1160649363@nixpkgs.nixlore.dev>
In-Reply-To: <225119.patch.af32997ae484@nixpkgs.nixlore.dev>
References: <225119@nixpkgs.nixlore.dev> <225119.patch.af32997ae484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225119#discussion_r1160649363
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
> @@ -104,7 +120,7 @@ rustPlatform.buildRustPackage rec {
>        # patchelf generates an ELF that binutils' "strip" doesn't like:
>        #    strip: not enough room for program headers, try linking with -N
>        # As a workaround, strip manually before running patchelf.
> -      strip -S $out/bin/alacritty
> +      ${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip -S $out/bin/alacritty

Just use `$STRIP`
