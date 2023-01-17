From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 17 Jan 2023 15:40:53 +0000
Message-ID: <188301.rc1072370375@nixpkgs.nixlore.dev>
In-Reply-To: <188301.rc969448408@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.rc969448408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r1072370375
X-GitHub-Login: ursi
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

Am I good to pull this out into its own function and submit a PR with both, or should it be pulled out and put into a separate PR?
