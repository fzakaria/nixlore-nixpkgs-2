From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Fri, 13 Jan 2023 09:43:20 +0000
Message-ID: <209099.rc1069152558@nixpkgs.nixlore.dev>
In-Reply-To: <209099@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069152558
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.nix b/lib/path/tests/prop.nix
> @@ -57,4 +67,33 @@ let
> [...]
> +    in
> +      # It should only succeed when there's only valid subpaths passed
> +      assert assertMsg
> +        (allValid -> try.success)
> +        "Even though all strings ${pretty list} are valid as a subpath, subpath.join failed";
> +      assert assertMsg
> +        (! allValid -> ! try.success)
> +        "Even though some string in ${pretty list} is invalid as a subpath, subpath.join succeeded";

```suggestion
        "`subpath.join` succeeded, but some string is not a valid subpath: ${pretty list}";
```
