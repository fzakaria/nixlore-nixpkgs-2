From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Fri, 13 Jan 2023 09:42:01 +0000
Message-ID: <209099.rc1069151195@nixpkgs.nixlore.dev>
In-Reply-To: <209099@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069151195
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.nix b/lib/path/tests/prop.nix
> @@ -57,4 +67,33 @@ let
> [...]
> +
> +      try = builtins.tryEval (path.subpath.join list);
> +      normalisedConcat = path.subpath.normalise (concatStringsSep "/" list);
> +    in
> +      # It should only succeed when there's only valid subpaths passed
> +      assert assertMsg
> +        (allValid -> try.success)
> +        "Even though all strings ${pretty list} are valid as a subpath, subpath.join failed";

```suggestion
        "`subpath.join` failed, but all strings are valid subpaths: ${pretty list}";
```
