From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Thu, 12 Jan 2023 22:05:25 +0000
Message-ID: <209099.rc1068714681@nixpkgs.nixlore.dev>
In-Reply-To: <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1068714681
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      => <error>
> +      subpath.join [ "../foo" ]
> +      => <error>
> +  */
> +  subpath.join = paths:
> +    assert assertMsg
> +      # Fast in case all paths are valid
> +      (all (path: subpathInvalidReason path == null) paths)

```suggestion
      (all (path: (subpathInvalidReason path) == null) paths)
```
As it is that requires firm memory of operator precedence to be sure to read it correctly. No strong opinion on this one though.

Since we have this highly readable function, why not let it cost one extra function call per item?

```suggestion
      (all isValid paths)
```
