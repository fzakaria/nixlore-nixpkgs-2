From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Sat, 04 Jun 2022 14:56:15 +0000
Message-ID: <168480.rc889563835@nixpkgs.nixlore.dev>
In-Reply-To: <168480.rc889553139@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev> <168480.rc889553139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#discussion_r889563835
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/goofys/default.nix b/pkgs/tools/filesystems/goofys/default.nix
> @@ -30,7 +30,8 @@ buildGoModule {
>      description = "A high-performance, POSIX-ish Amazon S3 file system written in Go.";
>      license = [ lib.licenses.mit ];
>      maintainers = [ lib.maintainers.adisbladis ];
> -    broken = stdenv.isDarwin; # needs to update gopsutil to at least v3.21.3 to include https://github.com/shirou/gopsutil/pull/1042
> +    # does not build with go 1.17
> +    broken = true;

Thanks for the ping. Fixed in https://github.com/NixOS/nixpkgs/pull/176255.
