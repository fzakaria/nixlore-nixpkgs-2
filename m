From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Fri, 13 Jan 2023 10:21:30 +0000
Message-ID: <208887.rc1069206844@nixpkgs.nixlore.dev>
In-Reply-To: <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1069206844
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -94,6 +95,47 @@ let
> [...]
> +      append /foo "../bar"
> +      => <error>
> +  */
> +  append = base: subpath:
> +    assert assertMsg (isPath base)
> +      "lib.path.append: The first argument is of type ${builtins.typeOf base}, but a path value was expected";
> +    assert assertMsg (subpathInvalidReason subpath == null)
> +      "lib.path.append: Second argument is not a valid subpath string: ${subpathInvalidReason subpath}";

```suggestion
    assert assertMsg (subpathInvalidReason subpath == null) ''
      lib.path.append: Second argument is not a valid subpath string:
          ${subpathInvalidReason subpath}
    '';
```
