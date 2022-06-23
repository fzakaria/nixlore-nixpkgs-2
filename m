From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Thu, 23 Jun 2022 11:04:41 +0000
Message-ID: <169447.rc904888098@nixpkgs.nixlore.dev>
In-Reply-To: <169447.rc860109116@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.rc860109116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r904888098
X-GitHub-Login: thiagokokada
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

> We are not putting something under $out/bin/res. We need to find another directory.

Is there a reason for this 🤔 ? I don't think this a huge issue, it should be a pure approach anyway.

Maybe we will have a `res` PATH exposed in `PATH` (since directories are executables), but again, this shouldn't be a huge issue.
