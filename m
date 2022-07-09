From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmd: enable on darwin
Date: Sat, 09 Jul 2022 15:33:09 +0000
Message-ID: <180855.rc917279932@nixpkgs.nixlore.dev>
In-Reply-To: <180855.patch.efa78245a3db@nixpkgs.nixlore.dev>
References: <180855@nixpkgs.nixlore.dev> <180855.patch.efa78245a3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180855#discussion_r917279932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmd/default.nix b/pkgs/development/libraries/libmd/default.nix
> @@ -1,14 +1,26 @@
> [...]
> +    urls = [
> +      "https://archive.hadrons.org/software/libmd/libmd-${version}.tar.xz"
> +      "https://libbsd.freedesktop.org/releases/libmd-${version}.tar.xz"
> +    ];
>      sha256 = "sha256-9RySEELjS+3e3tS3VVdlZVnPWx8kSAM7TB7sEcB+Uw8=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

This patch looks okay to apply on all platforms so it might be better to do so to prevent bitrot.
