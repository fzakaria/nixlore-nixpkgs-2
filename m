From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 01 Sep 2023 09:09:25 +0000
Message-ID: <237439.rc1312781339@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1312781339
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
> +  # if the overlay has to be applied multiple times
> +  packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
> +in
> +self: super:
> +mapAttrs (name: file:
> +  self.callPackage file { }
> +) packageFiles

Did you try this? It might release a significant number of thunks, including their closures, including the `readDir` attrsets and such.

```suggestion
) (builtins.deepSeq packageFiles packageFiles)
```

The cost of the computation may or may not pay off thanks/despite reduced gc times later.
As for memory I would expect a reduction, but I haven't tried it. The way to measure it is with the final heap size (`NIX_SHOW_STATS=1`), but unfortunately that measure is rounded and noisy. I think Nix needs to do a full GC before reporting stats...
- https://github.com/NixOS/nix/pull/8895
