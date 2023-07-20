From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Thu, 20 Jul 2023 20:06:50 +0000
Message-ID: <244358.rc1269913687@nixpkgs.nixlore.dev>
In-Reply-To: <244358.rc1268266262@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.rc1268266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1269913687
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,6 +271,46 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
>          joinRelPath components;
>  
> +  /*
> +  Split the filesystem root from a path.
> +  The result is an attribute set with these attributes:
> +
> +  - `root`: The filesystem root of the path, meaning that this directory has no parent directory.
> +  - `subpath`: The normalised subpath string that leads to the given path from the filesystem root, see `lib.path.subpath.normalise`

The code now links to `normalise` and `append` using proper markdown. I think this should be resolved with that.

Edit: I rediscovered that we do actually have a definition for subpaths in the design document: https://github.com/NixOS/nixpkgs/blob/dd6ef71d58327f736de4cf7b7217a1f9e531c4dc/lib/path/README.md#L20-L21

I now also inlined this definition almost verbatim in `subpath.isValid`.
