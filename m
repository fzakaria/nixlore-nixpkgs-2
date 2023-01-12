From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Thu, 12 Jan 2023 22:33:52 +0000
Message-ID: <209099.rc1068735673@nixpkgs.nixlore.dev>
In-Reply-To: <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1068735673
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +          if subpathInvalidReason path != null
> +          then throw "lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string: ${subpathInvalidReason path}"
> +          else i + 1
> +        ) 0 paths;
> +
> +        # The trigger should never evaluate, but if it does for some reason
> +        # we'll still throw a good error. abort so it's not `tryEval`-catchable
> +        fallbackAbort = abort "lib.path.subpath.join: This should never happen and indicates a bug! Some passed element was detected as invalid but we couldn't find it!";

`fallback` should be perfectly clear as a name here.

```suggestion
        fallback = abort ''

          lib.path.subpath.join: Some passed element was detected as invalid but we could not identify it.

          This should never happen and indicates a bug!
          Please open an issue: https://github.com/NixOS/nixpkgs/issues/new/choose
          Attach the error output and ping @infinisil and @fricklerhandwerk.
        '';
```

We may want to get notified about this, for scientific curiosity. 😄 
Probably those maintainers should come from some single source of truth. How sad we don't have `meta` for libraries. We could at least take this from the main maintainer list so there will be an eval error if any one of us disappears.

Note: the empty line is because otherwise the error message is printed in a weird way:

```
error: evaluation aborted with the following error message: '
       lib.path.subpath.join: This should never happen and indicates a bug!
       Please open an issue: https://github.com/NixOS/nixpkgs/issues/new/choose
       Attach the error output and ping @infinisil and @fricklerhandwerk.
       '
```
