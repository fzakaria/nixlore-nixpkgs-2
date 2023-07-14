From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 14 Jul 2023 15:24:01 +0000
Message-ID: <237439.rc1263861050@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1263000645@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1263000645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263861050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/named-hierarchy-files.nix b/pkgs/top-level/named-hierarchy-files.nix
> @@ -0,0 +1,108 @@
> [...]
> +# This is why everything here is computed in a `let in` binding at the top.
> +let
> +
> +  # We don't _need_ `lib` here, but importing it wouldn't be detrimental to performance either because of Nix's `import` cache
> +  inherit (builtins) attrNames elemAt length mapAttrs readDir;
> +
> +  # Warning: Do not make this configurable, otherwise the `import` evaluation cache won't work!
> +  baseDirectory = ../by-name;

Sounds good, though note that this will delay this PR further.

I'll go for an interface like this (name bikeshedding appreciated):
`mapMergeAttrs :: (Any -> Attrs) -> [ Any ] -> Attrs`

this should work with minimal performance loss
