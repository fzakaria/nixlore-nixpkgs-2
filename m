From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lark-parser: 0.11.2 -> 0.11.3, python3Packages.cassandra-driver: 3.24.0 -> 3.25.0, pythonPackages.gremlinpython: unbreak
Date: Fri, 07 May 2021 20:15:04 +0000
Message-ID: <121719.rc628485783@nixpkgs.nixlore.dev>
In-Reply-To: <121719.patch.a8d4131257c0@nixpkgs.nixlore.dev>
References: <121719@nixpkgs.nixlore.dev> <121719.patch.a8d4131257c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121719#discussion_r628485783
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-parser/default.nix b/pkgs/development/python-modules/lark-parser/default.nix
> @@ -2,34 +2,36 @@
> [...]
> -    "test_override_rule"  # has issue with file access paths
> -  ];
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # Official way to run the tests. Runs unittest internally.
> +    # pytest produces issues with some test resource paths (relies on __main__)
> +    python -m tests

```suggestion
    ${python.interpreter} -m tests
```
