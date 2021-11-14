From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Sun, 14 Nov 2021 23:01:18 +0000
Message-ID: <145955.rc748924605@nixpkgs.nixlore.dev>
In-Reply-To: <145955.rc748902904@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev> <145955.rc748902904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#discussion_r748924605
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bsdiff/default.nix b/pkgs/tools/compression/bsdiff/default.nix
> @@ -10,7 +10,26 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "sha256-Of4aOcI0rsgdRzPqyw2VRn2p9wQuo3hdlgDTBdXGzoc=";
> +    })
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/b/bsdiff/4.3-22/debian/patches/32-bug-632585-use-int32_t-instead-off_t-for-file-size.patch";
> +      sha256 = "sha256-SooFnFK4uKNXvXQb/LEcH8GocnRtkryExI4b3BZTsAY=";
> +    })
> +    ./CVE-2020-14315.patch
> +    ./include-systypes.patch

If I'm not mistaken it's right there in pkgs/tools/compression/bsdiff and was added with commit 960690e
