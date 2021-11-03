From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] most: enable parallel building
Date: Wed, 03 Nov 2021 22:38:08 +0000
Message-ID: <144382.rc742394821@nixpkgs.nixlore.dev>
In-Reply-To: <144382.rc741760179@nixpkgs.nixlore.dev>
References: <144382@nixpkgs.nixlore.dev> <144382.rc741760179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144382#discussion_r742394821
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/most/default.nix b/pkgs/tools/misc/most/default.nix
> @@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "008537ns659pw2aag15imwjrxj73j26aqq90h285is6kz8gmv06v";
>    };
>  
> +  patches = [
> +    # Upstream patch to fix parallel build failure
> +    ./parallel-make.patch

Yes, it's an upstreamed patch. From what I understand there is no HTTP UI for most project. Only git (and snapshots): https://www.jedsoft.org/snapshots/.
