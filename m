From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:52:59 +0000
Message-ID: <205190.rc1049493877@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049493877
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> [...]
> +
> +# Looks up a normalisation result for a string
> +# Checks that the normalisation is only failing iff it's an invalid subpath
> +# For valid subpaths, returns 0 and prints the normalisation result
> +# For invalid subpaths, returns 1
> +normalise() {
> +    local str=$1
> +    # Uses the same check for validity as in ../path.nix

```suggestion
    # Uses the same check for validity as in the library implementation
```

It's worth noting, but that may change with time. Not sure if this comment should stay at all, unless it's trying to warn us that this setup may not be helpful *because* it uses the exact same validation.
