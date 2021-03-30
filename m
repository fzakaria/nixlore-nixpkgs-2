From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Tue, 30 Mar 2021 17:27:42 +0000
Message-ID: <99063.rc604294847@nixpkgs.nixlore.dev>
In-Reply-To: <99063@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r604294847
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/genomicsqlite/default.nix b/pkgs/development/libraries/genomicsqlite/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    sed -i 's|genomicsqlite|pthread libsqlite3.so.0 genomicsqlite|' loaders/CMakeLists.txt
> +  '';
> +
> +  installPhase = ''
> +    for b in vcf_into_sqlite sam_into_sqlite vcf_lines_into_sqlite ; do
> +      install -D loaders/$b $out/bin/$b
> +    done
> +    install -D libgenomicsqlite.so $out/lib/libgenomicsqlite.so

No `install` target? Also, hooks are missing:

https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/explicit-phases.md
