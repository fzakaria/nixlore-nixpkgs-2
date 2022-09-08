From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 02:43:37 +0000
Message-ID: <190129.rc965452010@nixpkgs.nixlore.dev>
In-Reply-To: <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965452010
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -106,7 +119,50 @@ stdenv.mkDerivation rec {
> [...]
> +                "$p" ||:
> +              patchelf \
> +                --set-rpath "${binary-rpath}" \
> +                "$p" ||:
> +            fi
> +          done
> +          # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +          find -exec touch -t 198001010000.00 {} +

Shouldn't we try to preserve the time from the original files?
Won't this break things like update detection or things like that? I know some software caches the modification date of files to avoid unnecessarily re-reading and/or re-checking them.

Also, seems like different files have different compression methods and dates are kept:
![image](https://user-images.githubusercontent.com/5892127/189026587-77f6a22f-d2b1-4608-9a92-78dfd54831be.png)
