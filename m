From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 19:42:21 +0000
Message-ID: <231127.rc1193030134@nixpkgs.nixlore.dev>
In-Reply-To: <231127.patch.b30ab8f1de88@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.patch.b30ab8f1de88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193030134
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    substituteInPlace $out/libexec/pgms/multi.sh \
> +      --replace '/bin/sh "$' '${bash}/bin/sh "$'
> +
> +    substituteInPlace $out/bin/ubench \
> +      --replace "$\$out$\$" "$out"

`--subst-var out`  should be more appropriate
https://github.com/NixOS/nixpkgs/blob/710a5498d52e7d662e6687d4c9c6232b0c0e19fe/doc/stdenv/stdenv.chapter.md?plain=1#L1106-L1108
