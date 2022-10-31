From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Drop unneeded dependencies
Date: Mon, 31 Oct 2022 07:04:35 +0000
Message-ID: <198546.rc1009085157@nixpkgs.nixlore.dev>
In-Reply-To: <198546.rc1008958481@nixpkgs.nixlore.dev>
References: <198546@nixpkgs.nixlore.dev> <198546.rc1008958481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198546#discussion_r1009085157
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -21,8 +21,12 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config installShellFiles ];
> -  buildInputs = [ libftdi1 libusb1 pciutils ]
> -    ++ lib.optional jlinkSupport libjaylink;
> +  buildInputs = [
> +    (libftdi1.override { cppSupport = false; pythonSupport = false; docSupport = false; })

Honestly, I like this way more because it's more obvious for me how the package is configured. Like I never look into all-packages.nix, just this file. This file is also referenced on search.nixos.org.
