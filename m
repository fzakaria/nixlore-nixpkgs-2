From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-dynamodb-lock: init at 0.9.3
Date: Sat, 07 Aug 2021 17:10:54 +0000
Message-ID: <117862.rc684656248@nixpkgs.nixlore.dev>
In-Reply-To: <117862.patch.386957b291e3@nixpkgs.nixlore.dev>
References: <117862@nixpkgs.nixlore.dev> <117862.patch.386957b291e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117862#discussion_r684656248
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dynamodb-lock/default.nix b/pkgs/development/python-modules/python-dynamodb-lock/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Fixes compatibility of the test suite with python3.9
> +    (fetchpatch {
> +      url = "https://github.com/rmcgibbo/python_dynamodb_lock/commit/35a77d79b4b8afc6d3947af3110de05be83e0c19.patch";
> +      sha256 = "0jfwd01vcgszqp4mml7rzsaxnns48j5n2cfphqr07f1cw0gbs41c";
> +    })

Add a link to your PR, and use the "upstream" link to the commit from your PR.

```suggestion
    # Fixes compatibility of the test suite with python3.9, see:
    # https://github.com/whatnick/python_dynamodb_lock/pull/4
    (fetchpatch {
      url = "https://github.com/whatnick/python_dynamodb_lock/commit/35a77d79b4b8afc6d3947af3110de05be83e0c19.patch";
      sha256 = "0jfwd01vcgszqp4mml7rzsaxnns48j5n2cfphqr07f1cw0gbs41c";
    })
```
