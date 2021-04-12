From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fprintd: add TOD support
Date: Mon, 12 Apr 2021 12:25:51 +0000
Message-ID: <117928.rc611582000@nixpkgs.nixlore.dev>
In-Reply-To: <117928.rc611182192@nixpkgs.nixlore.dev>
References: <117928@nixpkgs.nixlore.dev> <117928.rc611182192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117928#discussion_r611582000
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation {
>      cp lib/udev/rules.d/60-libfprint-2-tod1-goodix.rules "$out/usr/lib/udev/rules.d/"
>    '';
>  
> +  passthru.driverPath = "/usr/lib/libfprint-2/tod-1";

Didn't find a better passage, but <https://nixos.org/manual/nixpkgs/unstable/#multiple-output-file-type-groups> lines out the convetion pretty decently.

I think it makes sense to stick to that since a lot of stuff expects this (for example man pages in `$out/usr/share/man` wouldn't be accessible, `$out/usr/bin` isn't added to `PATH`…).
