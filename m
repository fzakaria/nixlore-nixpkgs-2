From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 00:13:53 +0000
Message-ID: <257351.rc1336496228@nixpkgs.nixlore.dev>
In-Reply-To: <257351.rc1336477019@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev> <257351.rc1336477019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#discussion_r1336496228
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -170,7 +171,7 @@ If a directory does not recursively contain any file, it is omitted from the sto
>          lib.fileset.toSource: `root` (${toString root}) is a file, but it should be a directory instead. Potential solutions:
>              - If you want to import the file into the store _without_ a containing directory, use string interpolation or `builtins.path` instead of this function.
>              - If you want to import the file into the store _with_ a containing directory, set `root` to the containing directory, such as ${toString (dirOf root)}, and set `fileset` to the file path.''
> -    else if ! hasPrefix root fileset._internalBase then
> +    else if ! fileset._internalIsEmptySingleton && ! hasPrefix root fileset._internalBase then

I don't see how this would produce an awkward error message? If it's the empty singleton, there's no base, so there's no path to check that it has root as a prefix.
