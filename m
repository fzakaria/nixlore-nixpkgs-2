From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:33:08 +0000
Message-ID: <205190.rc1046411439@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1214354770@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1214354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046411439
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +      # Special case of a single "." path component. Such a case leaves a
> +      # componentCount of -1 due to the skipStart/skipEnd not verifying that
> +      # they don't refer to the same character
> +      if path == "." then []
> +
> +      # And we can use this to generate the result list directly. Doing it this
> +      # way over a combination of `filter`, `init` and `tail` makes it more
> +      # efficient, because we don't allocate any intermediate lists

```suggestion
      # Generate the result list directly. This is more efficient than a
      # combination of `filter`, `init` and `tail`, because here we don't
      # allocate any intermediate lists
```
