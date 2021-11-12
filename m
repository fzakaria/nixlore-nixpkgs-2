From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix cross
Date: Fri, 12 Nov 2021 20:32:33 +0000
Message-ID: <145266.rc748569692@nixpkgs.nixlore.dev>
In-Reply-To: <145266.rc747798951@nixpkgs.nixlore.dev>
References: <145266@nixpkgs.nixlore.dev> <145266.rc747798951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145266#discussion_r748569692
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -16,17 +18,17 @@ stdenv.mkDerivation rec {
> [...]
> -    pkg-config
>      gettext
>      libtool
>    ];
>  
>    buildInputs = [
>      libjpeg
> +    libtool

You don't think it would be redundant?  It'll be pretty obvious that it's required as soon as anybody tries to remove it (assuming they try cross compiling, which I'd hope they would when removing a dependency shared between buildInputs and nativeBuildInputs…).
