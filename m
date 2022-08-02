From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raft-canonical: ignore broken test
Date: Tue, 02 Aug 2022 15:44:24 +0000
Message-ID: <184524.rc935754545@nixpkgs.nixlore.dev>
In-Reply-To: <184524.rc935632971@nixpkgs.nixlore.dev>
References: <184524@nixpkgs.nixlore.dev> <184524.rc935632971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184524#discussion_r935754545
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raft-canonical/default.nix b/pkgs/development/libraries/raft-canonical/default.nix
> @@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # Ignore broken test, likely not causing huge breakage
> +  # (https://github.com/canonical/raft/issues/292)
> +  prePatch = ''

Fixed and force-pushed.
