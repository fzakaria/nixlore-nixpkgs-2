From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merge some of flake-utils into nixpkgs
Date: Sat, 15 May 2021 15:59:54 +0000
Message-ID: <123117.rc632976493@nixpkgs.nixlore.dev>
In-Reply-To: <123117.patch.2e3ef710e718@nixpkgs.nixlore.dev>
References: <123117@nixpkgs.nixlore.dev> <123117.patch.2e3ef710e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117#discussion_r632976493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -302,6 +302,35 @@ rec {
> [...]
> +  /* Builds a map from <attr>=value to <attr>.<item>=value for each item in
> +   * the list.
> +   *
> +   * This is mainly useful for flake-like structures.
> +   *
> +   * Type:
> +   *   mapAttrsJump ::
> +   *     [String] -> (String -> AttrSet) -> AttrSet<String, AttrSet>

Same with the type here
```suggestion
   *     [a] -> (a -> AttrSet<b, c>) -> AttrSet<b, AttrSet<a, c>>
```
