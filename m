From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Sun, 20 Dec 2020 22:34:11 +0000
Message-ID: <106908.rc546445833@nixpkgs.nixlore.dev>
In-Reply-To: <106908.patch.ccfd26ef14ea@nixpkgs.nixlore.dev>
References: <106908@nixpkgs.nixlore.dev> <106908.patch.ccfd26ef14ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106908#discussion_r546445833
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -134,7 +145,7 @@ then
>      done
>  fi
>  
> -if [ -e "@out@/nix-support/dynamic-linker-m32" ] && (( "$link32" )); then
> +if [[ "$link32" = "0" && "$setDynamicLinker" = 1 && -e "@out@/nix-support/dynamic-linker-m32" ]]; then

As pointed out in #107253, `(( "$link32" ))` is an arithmetic expansion that returns true (status 0) if `$link32` is nonzero, not if it’s zero.
