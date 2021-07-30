From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Fri, 30 Jul 2021 09:56:37 +0000
Message-ID: <97145.rc679803732@nixpkgs.nixlore.dev>
In-Reply-To: <97145.patch.14fbf575ecd4@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev> <97145.patch.14fbf575ecd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#discussion_r679803732
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
> @@ -1,38 +1,101 @@
> [...]
>      lib.concatStringsSep "-" (filter (x: !(isList x)) (split "[^a-zA-Z0-9_=.?-]+" x));
>  
>  in stdenvNoCC.mkDerivation rec {
> -  inherit name;
> +  inherit name makeUInitrd extension uInitrdArch prepend;
>  
> -  builder = ./make-initrd.sh;
> +  ${if makeUInitrd then "uinitrdCompression" else null} = uInitrdCompression;

`unitrdCompression` is not camelcased
