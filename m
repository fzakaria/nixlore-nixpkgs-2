From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Mon, 25 Oct 2021 07:30:04 +0000
Message-ID: <141143.rc735326229@nixpkgs.nixlore.dev>
In-Reply-To: <141143.rc735250919@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.rc735250919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r735326229
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,180 +1,96 @@
> [...]
> +        mkdir -p $out/{lib/${untarDir}/conf,bin,lib}
> +        mv * $out/lib/${untarDir}
>  
> -        installPhase = ''
> -          mkdir -p $out/share/doc/hadoop
> -          cp -dpR * $out/
> -          mv $out/*.txt $out/share/doc/hadoop/
> +        for n in $(find $out/lib/${untarDir}/bin -type f ! -name "*.*"); do

sorry for not being clear. The extglob returns directories and those need a test in the for loop.
I don't feel too strongly about the extglob.
Interesting that the performance is better with the find!
