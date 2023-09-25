From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Mon, 25 Sep 2023 23:33:36 +0000
Message-ID: <257351.rc1336477668@nixpkgs.nixlore.dev>
In-Reply-To: <257351.patch.4f35f003e6e5@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev> <257351.patch.4f35f003e6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#discussion_r1336477668
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -156,7 +157,7 @@ If a directory does not recursively contain any file, it is omitted from the sto
>            lib.fileset.toSource: `root` is of type ${typeOf root}, but it should be a path instead.''
>      # Currently all Nix paths have the same filesystem root, but this could change in the future.
>      # See also ../path/README.md
> -    else if rootFilesystemRoot != filesetFilesystemRoot then
> +    else if ! fileset._internalIsEmptySingleton && rootFilesystemRoot != filesetFilesystemRoot then

This will print `fileset: root "null"` in case of error, which won't be very helpful if you don't know there is such a thing as an empty file set without a base path.
