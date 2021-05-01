From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 17:48:30 +0000
Message-ID: <121402.rc624542057@nixpkgs.nixlore.dev>
In-Reply-To: <121402.rc624538995@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev> <121402.rc624538995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#discussion_r624542057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/i2c-tools/default.nix b/pkgs/os-specific/linux/i2c-tools/default.nix
> @@ -1,12 +1,18 @@
> [...]
>    pname = "i2c-tools";
>    version = "4.2";
>  
> -  src = fetchurl {
> -    url = "https://www.kernel.org/pub/software/utils/i2c-tools/${pname}-${version}.tar.xz";
> -    sha256 = "1mmc1n8awl3winyrp1rcxg94vjsx9dc1y7gj7y88blc2f2ydmwip";
> +  src = fetchgit {
> +    url = "https://git.kernel.org/pub/scm/utils/i2c-tools/i2c-tools.git";

Hmm, it does `clean_git fetch ${builder:+--progress} --depth 1 origin +"$ref" || return 1`

Do you feel like it's likely that using arbitrary commits will be needed?
