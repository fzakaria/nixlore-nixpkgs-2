From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Mon, 29 Aug 2022 18:11:15 +0000
Message-ID: <188354.rc957656325@nixpkgs.nixlore.dev>
In-Reply-To: <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957656325
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,34 @@
> [...]
> +      (lib.filesystem.listFilesRecursive dir)
> +  );
> +
> +  # find: String -> Path -> [ Path ]
> +  #
> +  # Given a POSIX regular expression and directory, return a filtered list containing the full
> +  # path to all files matching the given regex recursively.
> +  #

```suggestion
  #
  # NOTE: If the path parameter is a derivation output, the derivation must be built
  #       before evaluation can proceed. This is commonly called "import from derivation"
  #       or IFD. Unlike a normal dependency, this creates a sequential bottleneck.
  #       If possible, process such directories in a build script instead of the Nix language.
  #       Nixpkgs disallows import from derivation. If the path parameter is a local directory,
  #       this note does not apply.
  #
```
