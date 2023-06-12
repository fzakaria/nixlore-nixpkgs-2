From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 12 Jun 2023 22:55:09 +0000
Message-ID: <237439.rc1227320249@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1227320249
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unit-files.nix b/pkgs/top-level/unit-files.nix
> @@ -0,0 +1,89 @@
> [...]
> +  baseDirectory = ../unit;
> +
> +  entries = readDir baseDirectory;
> +  shards = attrNames entries;
> +
> +  # Return the name mappings in a single shard
> +  # Type: String -> AttrsOf Path
> +  namesForShard = shard:

If this function returned a list of name value pairs instead, and calling `builtins.listToAttrs` only after merging all lists, what would be the performance characteristic of that? Would it allow us to get rid of the binaryMerge? Especially given that `builtins.concatLists` exists, but maybe I'm naive to hope that it would be faster because of that.
