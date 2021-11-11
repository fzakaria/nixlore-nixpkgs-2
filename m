From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Release Notes 21.11, adding Dyalog APL to interpreters
Date: Thu, 11 Nov 2021 17:51:12 +0000
Message-ID: <137054.rc747703943@nixpkgs.nixlore.dev>
In-Reply-To: <137054.rc706614969@nixpkgs.nixlore.dev>
References: <137054@nixpkgs.nixlore.dev> <137054.rc706614969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137054#discussion_r747703943
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dyalog/default.nix b/pkgs/development/interpreters/dyalog/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +        patchelf --set-rpath "$out/lib:${dyalogLibPath}" \
> +                 $lib
> +      done
> +
> +      find $out/ -executable -not -name "*.so*" -type f | while read bin; do
> +        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +                 --set-rpath "$out/lib:${dyalogLibPath}" \
> +                 $bin || true

It fails when running `patchElf` on the `aplkeys.sh` file, which is a script that sets the apl keyboard for X. 

Unrelated but from browsing apl forums this script is consistently referred to, to set the APL key on Linux so I've moved it to `bin` in https://github.com/NixOS/nixpkgs/pull/137054/commits/3f20a2bba0a96daad77a006c60335ab298545eac
