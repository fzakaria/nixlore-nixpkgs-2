From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Mon, 06 Nov 2023 07:32:51 +0000
Message-ID: <248682.rc1382873902@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1382865712@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1382865712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382873902
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -62,7 +64,17 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [
>      gtk4
> -    vte-gtk4
> +    (vte-gtk4.overrideAttrs (old: lib.optionalAttrs sixelSupport {

> 
>     make blackbox-terminal always use version of vte that's listed in Flatpack
>     make sixel support optional flag, that's disabled by default
>     need approval from blackbox-terminal maintainer
>
