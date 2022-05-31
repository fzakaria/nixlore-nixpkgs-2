From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Tue, 31 May 2022 10:05:08 +0000
Message-ID: <173498.rc885451271@nixpkgs.nixlore.dev>
In-Reply-To: <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev> <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885451271
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -337,6 +351,24 @@ stdenv.mkDerivation {
> [...]
> +        else if targetPlatform.isx86_64 then "i386pep"
> +        else if targetPlatform.isAarch32 then "thumb2pe"
> +        else if targetPlatform.isAarch64 then "arm64pe"
> +        else throw "unsupported target arch for lld";
> +    in ''
> +      export mtype=${mtype}
> +      substituteAll ${./add-lld-ldflags-before.sh} add-local-ldflags-before.sh
> +      cat add-local-ldflags-before.sh >> $out/nix-support/add-local-ldflags-before.sh

Can you change the other writes to `$out/nix-support/add-local-ldflags-before.sh` to append as well? I'm a bit concerned that somebody starts overwriting additions accidentally by reordering code in here.
