From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Tue, 15 Mar 2022 01:21:30 +0000
Message-ID: <153542.rc826502130@nixpkgs.nixlore.dev>
In-Reply-To: <153542.patch.fbbc67ab2413@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.patch.fbbc67ab2413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r826502130
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -199,6 +205,12 @@ stdenv.mkDerivation rec {
> [...]
>        fi
>      done < <(find $out $lib $doc -type f -print0)
> +    ${lib.optionalString (lib.versionAtLeast version "11") ''
> +      while IFS= read -r -d $'\0' i; do
> +        echo "patching $i..."
> +        patchelf --set-rpath "$rpath:$out/target-linux-x64" $i
> +      done < <(find $out/target-linux-x64 -type f -name '*.so' -print0)
> +    ''}

nit: use `''stuff'' + lib.optionalString ... ''optional stuff'';` instead of `''stuff ${lib.optionalString ... "optional stuff''}'';`
