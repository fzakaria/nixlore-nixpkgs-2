From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Mon, 06 Mar 2023 20:03:44 +0000
Message-ID: <219421.rc1126972944@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1126766459@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1126766459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1126972944
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fortify-headers/default.nix b/pkgs/development/libraries/fortify-headers/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "fortify-headers";
> +  version = "1.1alpine1";
> +
> +  # upstream only accessible via git - unusable during bootstrap, hence
> +  # extract from the alpine package
> +  src = fetchurl {
> +    url = "https://dl-cdn.alpinelinux.org/alpine/v3.17/main/x86_64/fortify-headers-1.1-r1.apk";

I'm the one calling this `1.1alpine1` - the `r1` is not an official designation, just alpine's release of the package. And it _does_ differ from upstream's package slightly, including a patch to fix `ppoll` on some systems https://git.alpinelinux.org/aports/commit/main/fortify-headers?id=4f60e618352e581f7f77a3842e29141da8992d5f. `r3` in fact includes patches for clang support, but I'm not using that one yet because I can't find a stable url for it, only appearing in the edge release.
