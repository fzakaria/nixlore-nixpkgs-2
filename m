From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fixup musl compilation
Date: Sat, 22 Aug 2020 20:58:59 +0000
Message-ID: <96022.rc475137836@nixpkgs.nixlore.dev>
In-Reply-To: <96022.rc475136029@nixpkgs.nixlore.dev>
References: <96022@nixpkgs.nixlore.dev> <96022.rc475136029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96022#discussion_r475137836
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./rtcwake-search-PATH-for-shutdown.patch
> +  ] ++ lib.optional stdenv.hostPlatform.isMusl [
> +    ./musl.patch

not submitted upstream. It's mostly a workaround an compatibility between glibc and the version of musl nix is running.
