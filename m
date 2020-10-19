From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Mon, 19 Oct 2020 23:38:39 +0000
Message-ID: <101096.rc508122809@nixpkgs.nixlore.dev>
In-Reply-To: <101096.patch.5f1d1bc57e80@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev> <101096.patch.5f1d1bc57e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#discussion_r508122809
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -42,4 +42,16 @@
> [...]
> +
> +
> +  # readTree: Path -> [ Path ]
> +  #
> +  # Given a directory, return a flattened list of all files within it.
> +  readTree = dir: lib.flatten(lib.mapAttrsToList(name: type:
> +    if (type == "directory") then
> +      lib.filesystem.readTree(dir + "/${name}")

```suggestion
  readTree = dir: lib.flatten (lib.mapAttrsToList (name: type:
    if type == "directory" then
      lib.filesystem.readTree (dir + "/${name}")
```

To make the style consistent
