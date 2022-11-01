From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: fix build on darwin
Date: Tue, 01 Nov 2022 00:13:20 +0000
Message-ID: <198813.rc1009969834@nixpkgs.nixlore.dev>
In-Reply-To: <198813.rc1009952003@nixpkgs.nixlore.dev>
References: <198813@nixpkgs.nixlore.dev> <198813.rc1009952003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198813#discussion_r1009969834
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
> @@ -42,6 +42,10 @@ stdenv.mkDerivation rec {
>      "CFLAGS+=-DHAVE_DIRECT_H"
>      "CFLAGS+=-DHAVE_SYMLINK=0"
>      "CFLAGS+=-DRESERVE_STD_EXT_IDS"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # Remove after https://github.com/eggert/tz/commit/5db8b3ba4816ccb8f4ffeb84f05b99e87d3b1be6

Sure, just did that.
