From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Sat, 12 Nov 2022 11:02:09 +0000
Message-ID: <188354.rc1020747033@nixpkgs.nixlore.dev>
In-Reply-To: <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r1020747033
X-GitHub-Login: roberth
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

Is there a need for this function?
