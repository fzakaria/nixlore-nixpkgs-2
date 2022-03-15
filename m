From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Tue, 15 Mar 2022 02:20:21 +0000
Message-ID: <153542.rc826524234@nixpkgs.nixlore.dev>
In-Reply-To: <153542.rc826502216@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.rc826502216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r826524234
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -199,6 +205,12 @@ stdenv.mkDerivation rec {
>          patchelf --set-rpath "$rpath2" --force-rpath $i
>        fi
>      done < <(find $out $lib $doc -type f -print0)
> +    ${lib.optionalString (lib.versionAtLeast version "11") ''
> +      while IFS= read -r -d $'\0' i; do
> +        echo "patching $i..."
> +        patchelf --set-rpath "$rpath:$out/target-linux-x64" $i

> It's defined on [L64](https://github.com/mcwitt/nixpkgs/blob/37f2a7a020d40590b40a8fbd77f76cec839046ff/pkgs/development/compilers/cudatoolkit/common.nix#L64)

Ah I see. Since `rpath` is only ever used in `preFixup`, let's move its definition into there. No need to pollute the larger `mkDerivation`. I know that you part of the code was pre-existing, but it's some low-hanging fruit while we're here.
