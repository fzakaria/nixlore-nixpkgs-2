From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Sat, 03 Dec 2022 01:14:40 +0000
Message-ID: <200718.rc1038656582@nixpkgs.nixlore.dev>
In-Reply-To: <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev> <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#discussion_r1038656582
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,373 @@
> [...]
> +  `normalise p != normalise q => $(stat ${p}) != $(stat ${q})`
> +
> +  Note: This law only holds if trailing slashes are not persisted, see the [trailing slashes decision](#trailing-slashes)
> +
> +### `difference`
> +
> +```haskell
> +difference :: AttrsOf Path -> { commonPrefix :: Path; suffix :: AttrsOf String; }

Ideas:

```
commonAncestry :: f Path -> { commonAncestor :: Path; relativePaths :: f String; }
  where f is one of
    attrsOf
    listOf
```
