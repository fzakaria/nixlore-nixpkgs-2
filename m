From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix cross
Date: Fri, 12 Nov 2021 21:09:59 +0000
Message-ID: <145266.rc748587260@nixpkgs.nixlore.dev>
In-Reply-To: <145266.rc747798951@nixpkgs.nixlore.dev>
References: <145266@nixpkgs.nixlore.dev> <145266.rc747798951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145266#discussion_r748587260
X-GitHub-Login: jtojnar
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

Personally, I tend to add a comment mentioning the specific component that is required when a package contains multiple components. Doubly so when the package is primarily used as a build-time tool so using it at runtime is contrary to expectations. For example, I completely forgot libltdl is a thing.

But when someone gets confused, they can always check blame (great commit message) so I would not say the comment is absolutely necessary.
