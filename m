From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Sat, 12 Nov 2022 12:37:11 +0000
Message-ID: <188354.rc1020756160@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc1020747033@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc1020747033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r1020756160
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -76,4 +76,48 @@ in
> [...]
> +  #   find ".+\\.h" ./src
> +  #
> +  # Returns:
> +  #  [ "./src/foo.h" ]
> +  find = pattern: dir: (builtins.filter
> +    (x: ((builtins.match pattern (toString x)) != null))
> +      (lib.filesystem.listFilesRecursive dir)
> +  );

@roberth for those that like regexp, rather than suffixes.
