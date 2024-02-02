From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: init at 0.7-3
Date: Fri, 02 Feb 2024 08:37:02 +0000
Message-ID: <254526.rc1475731796@nixpkgs.nixlore.dev>
In-Reply-To: <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
References: <254526@nixpkgs.nixlore.dev> <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254526#discussion_r1475731796
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foonathan-memory/package.nix b/pkgs/by-name/fo/foonathan-memory/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      model has many flaws. Over the course of the years many solutions have
> +      been proposed, for example EASTL. This library is another. But instead of
> +      trying to change the STL, it works with the current implementation.
> +    '';
> +
> +    license = licenses.zlib;
> +    maintainers = with maintainers; [ panicgh ];
> +    platforms = with platforms; linux;

This seems to support both darwin and windows (and probably BSD) as well.

Feel free to mark darwin as broken if ofborg complains.

```suggestion
    platforms = with platforms; unix ++ windows;
```
