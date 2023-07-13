From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 20:05:49 +0000
Message-ID: <237439.rc1263005997@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263005997
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/named-hierarchy-files.nix b/pkgs/top-level/named-hierarchy-files.nix
> @@ -0,0 +1,108 @@
> [...]
> +        (name: _: baseDirectory + "/${shard}/${name}/package.nix")
> +        (readDir (baseDirectory + "/${shard}"));
> +
> +  # Merge the name mappings of all shards between the indices start (inclusive) and end (exclusive)
> +  # This ignores any potential duplicates for efficiency
> +  # Invariant: start < end
> +  # Type: Int -> Int -> AttrsOf Path
> +  binaryMerge = start: end:

```suggestion
  # Type: Int -> Int -> AttrsOf Path
  binaryMerge = start: end:
    # Invariant: start < end
```
Names aren't part of the public interface of a function. (attribute names would be)
