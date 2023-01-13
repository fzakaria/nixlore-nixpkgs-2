From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Fri, 13 Jan 2023 09:53:24 +0000
Message-ID: <209099.rc1069163466@nixpkgs.nixlore.dev>
In-Reply-To: <209099@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069163466
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.nix b/lib/path/tests/prop.nix
> @@ -57,4 +67,33 @@ let
>        # Return an empty string when failed
>        if tryOnce.success then tryOnce.value else "";
>  
> -in lib.genAttrs strings normaliseAndCheck
> +  # Checks the subpathJoin properties for a list of path-like values
> +  subpathJoinCheck = list:

```suggestion
  # Ensure that desired properties of `subpath.join` hold for a given list of path-like strings
  assertSubpathJoin = list:
```

The name should indicate that the result is `true` on success. Otherwise, how does "check something" relate to the output "failure" or `true`? Reading the expression to the end had left me confused why we returned `true` in the end. It may as well be called `subPathJoinIsCorrect`, `subpathJoinPropertiesHold`, or something like that, the name just should reflect that the result is `true` in the happy path.
