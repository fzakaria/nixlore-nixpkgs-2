From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: add coreutils to saver_blank script path
Date: Fri, 07 Jan 2022 13:55:43 +0000
Message-ID: <153837.rc780277314@nixpkgs.nixlore.dev>
In-Reply-To: <153837.patch.024078b70f81@nixpkgs.nixlore.dev>
References: <153837@nixpkgs.nixlore.dev> <153837.patch.024078b70f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153837#discussion_r780277314
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xsecurelock/default.nix b/pkgs/tools/X11/xsecurelock/default.nix
> @@ -16,9 +16,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      autoreconfHook pkg-config
>    ];
> +
>    buildInputs = [
>      libX11 libXcomposite libXft libXmu libXrandr libXext libXScrnSaver
> -    pam apacheHttpd pamtester
> +    pam apacheHttpd pamtester makeWrapper

`makeWrapper` needs to go into `nativeBuildInputs`.
