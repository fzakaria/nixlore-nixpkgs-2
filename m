From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 14 Jul 2023 14:51:30 +0000
Message-ID: <237439.rc1263829343@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1263005997@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1263005997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263829343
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

I guess I'm extrapolating from
 - name changes are not observable by callers
 - names used in a function implementation aren't always optimal, either for brevity or to avoid shadowing something in their scope

Combining those, you may conclude that argument names should not be considered as part of the public interface, although it is somewhat subjective.

I suppose you could use an `assert`, or a commented out one so we don't have to think too much about performance
```suggestion
  # Type: Int -> Int -> AttrsOf Path
  binaryMerge = start: end:
    # assert start < end;
```
