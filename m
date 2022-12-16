From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Fri, 16 Dec 2022 04:48:28 +0000
Message-ID: <206286.rc1050368036@nixpkgs.nixlore.dev>
In-Reply-To: <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1050368036
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -1,82 +1,39 @@
> [...]
> -    cd "$NIX_BUILD_TOP/$name/uclibc-sources"
> -    for file in Config.mk tools/libxc/Makefile tools/misc/Makefile tools/misc/lomount/Makefile tools/xenstore/Makefile; do
> -      substituteInPlace "$file" --replace -Werror ""
> -    done
> -    make -C tools/include
> -    make -C tools/libxc
> -    make -C tools/xenstore
> +    make

And we should be able to remove `postPatch`

```suggestion
    make RELEASE=nixpkgs
```
