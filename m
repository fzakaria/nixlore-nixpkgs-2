From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Tue, 13 Jun 2023 16:20:48 +0000
Message-ID: <222981.rc1228397657@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1228397657
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +
> +  # Create a fileset structure
> +  # Type: Path -> <tree> -> <fileset>
> +  _create = base: tree: {
> +    _type = "fileset";
> +    # All attributes are internal
> +    _base = base;
> +    _tree = tree;

Just had a call with @roberth where we concluded that this would be even better to make sure people know these are internal:
```suggestion
    _internalBase = base;
    _internalTree = tree;
```
