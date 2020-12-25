From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Fri, 25 Dec 2020 22:54:55 +0000
Message-ID: <107596.rc548919461@nixpkgs.nixlore.dev>
In-Reply-To: <107596.rc548914588@nixpkgs.nixlore.dev>
References: <107596@nixpkgs.nixlore.dev> <107596.rc548914588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107596#discussion_r548919461
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/add-flags.sh b/pkgs/build-support/bintools-wrapper/add-flags.sh
> @@ -25,6 +26,10 @@ if [ -e @out@/nix-support/libc-ldflags ]; then
>      NIX_LDFLAGS_@suffixSalt@+=" $(< @out@/nix-support/libc-ldflags)"
>  fi
> 
> +if [ -z "$NIX_DYNAMIC_LINKER_@suffixSalt@" ] && [ -e @out@/nix-support/dynamic-linker ]; then

maybe needs `[[`...`]]`
