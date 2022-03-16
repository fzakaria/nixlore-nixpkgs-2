From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Wed, 16 Mar 2022 10:13:01 +0000
Message-ID: <147077.rc827836552@nixpkgs.nixlore.dev>
In-Reply-To: <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r827836552
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -78,6 +78,103 @@ rec {
> [...]
> +
> +     Properties:
> +     - Updates to deeper attribute paths are applied before updates to more
> +       shallow attribute paths
> +     - Multiple updates to the same attribute path are applied in the order
> +       they appear in the update list
> +     - If there is an update for an attribute path that would recurse into an
> +       existing value that's not an attribute set, an error is thrown

"recurse" is part of the implementation, not the domain.

```suggestion
     - If any but the last `path` element leads into a value that is not an
       attribute set, an error is thrown.
```
