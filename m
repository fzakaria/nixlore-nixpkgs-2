From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 17 Jan 2023 20:55:46 +0000
Message-ID: <188301.rc1072806638@nixpkgs.nixlore.dev>
In-Reply-To: <188301.rc969448408@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.rc969448408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r1072806638
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
> [...]
> +    let
> +      includedPaths =
> +        builtins.filter
> +          filter
> +          (lib.filesystem.listFilesRecursive src);
> +
> +      name =
> +        # Fix the problem of store paths names causing a rebuild every time they change.

@ursi I'm not entirely sure I understand this name handling here. What exactly does it do and what use cases are affected by this?
