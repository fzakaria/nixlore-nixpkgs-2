From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: init
Date: Mon, 23 Oct 2023 00:27:32 +0000
Message-ID: <260265.rc1368009918@nixpkgs.nixlore.dev>
In-Reply-To: <260265.patch.f4e004304952@nixpkgs.nixlore.dev>
References: <260265@nixpkgs.nixlore.dev> <260265.patch.f4e004304952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260265#discussion_r1368009918
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -533,4 +533,32 @@ rec {
> [...]
> +            recurse (path + "/${name}") subtree
> +          else if
> +            predicate {
> +              inherit name;
> +              type = subtree;
> +              # To ensure forwards compatibility with more arguments being added in the future,
> +              # adding an attribute which can't be deconstructed :)
> +              "lib.fileset.fileFilter: The predicate function passed as the first argument must be able to handle extra attributes for future compatibility. If you're using `{ name, file }:`, use `{ name, file, ... }:` instead." = null;

Uh, nice one!
