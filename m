From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Mon, 25 Oct 2021 04:49:15 +0000
Message-ID: <141143.rc735254273@nixpkgs.nixlore.dev>
In-Reply-To: <141143.rc735250919@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.rc735250919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r735254273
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

I just tested and it returns directories as well.
You will need to add a check for directory in the for.
I feel the extglob is a little more readable, but it's mostly a style preference. If you feel strongly about keeping the find, just let me know.
