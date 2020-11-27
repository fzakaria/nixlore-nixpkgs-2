From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp: fix CVE-2020-29129
Date: Fri, 27 Nov 2020 21:44:55 +0000
Message-ID: <105157.rc531792406@nixpkgs.nixlore.dev>
In-Reply-To: <105157.patch.984271bde32a@nixpkgs.nixlore.dev>
References: <105157@nixpkgs.nixlore.dev> <105157.patch.984271bde32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105157#discussion_r531792406
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libslirp/default.nix b/pkgs/development/libraries/libslirp/default.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0pzgjj2x2vrjshrzrl2x39xp5lgwg4b4y9vs8xvadh1ycl10v3fv";
>    };
>  
> +  patches = [
> +    # https://lists.freedesktop.org/archives/slirp/2020-November/000115.html
> +    # remove >4.3.1
> +    ./CVE-2020-29129.patch

Could use `fetchpatch`?

https://gitlab.freedesktop.org/slirp/libslirp/-/commit/2e1dcbc0c2af64fcb17009eaf2ceedd81be2b27f.patch
