From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:44:04 +0000
Message-ID: <205190.rc1046419643@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1214354770@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1214354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046419643
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +    # error on absolute path
> +    subpath.normalise "/foo"
> +    => <error>
> +  */
> +  subpath.normalise = path:
> +    assert isValidSubpath path "lib.path.subpath.normalise: Argument ${pretty path} is not a valid subpath string";
> +    let components = splitSubpath path "lib.path.subpath.normalise: Argument ${path} can't be normalised";
> +    in joinSubpath components;

```suggestion
    join (split path);
```
No errors left to throw.
