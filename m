From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] libxml2: Backport CVE fixes from v2.9.13 and v2.9.14
Date: Thu, 05 May 2022 19:21:18 +0000
Message-ID: <171516.rc866240416@nixpkgs.nixlore.dev>
In-Reply-To: <171516.patch.61220008cb18@nixpkgs.nixlore.dev>
References: <171516@nixpkgs.nixlore.dev> <171516.patch.61220008cb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171516#discussion_r866240416
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -35,6 +35,26 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "1rwb2xbvddkqgigdq9vjzqqaj6hhrhzk8m6hkcicqrc4ik9d636r";
> +    })
> +
> +    # Fix [CVE-2022-29824] Integer overflow in xmlBuf and xmlBuffer
> +    # See https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.9.14
> +    # Page https://nvd.nist.gov/vuln/detail/CVE-2022-29824 links the fix commits for
> +    # `libxml2` master and the 2.9.14 backport we use here.
> +    # TODO: Remove once this package is >= v2.9.14

I don't see that ever happening on this branch ;)
