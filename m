From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Thu, 28 Apr 2022 15:05:32 +0000
Message-ID: <169447.rc861004802@nixpkgs.nixlore.dev>
In-Reply-To: <169447.rc860109116@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.rc860109116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r861004802
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    # Binaries
> +    install -Dm755 peazip $out/bin/peazip
> +    install -Dm755 pea $out/bin/pea
> +
> +    ## Symlink the available compression algorithm programs.
> +    mkdir -p $out/bin/res/bin/7z
> +    ln -s ${_7zz}/bin/7zz $out/bin/res/bin/7z/7z

The problem is that peazip is looking for the executables in exactly those directory relative to it. I haven't found any paths in the source code pointing to the files either and I'm not familiar enough with pascal to know how to change it. Can we put that folder somewhere else and then symlink it to `$out/bin/res`?
