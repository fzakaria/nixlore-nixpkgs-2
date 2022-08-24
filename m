From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Wed, 24 Aug 2022 21:36:15 +0000
Message-ID: <187533.rc954320878@nixpkgs.nixlore.dev>
In-Reply-To: <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev> <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r954320878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    grpcio-tools
> +  ] ++ passthru.optional-dependencies.compiler;
> +
> +  # The tests require the generation of code before execution. This requires
> +  # the protoc-gen-python_betterproto script from the packge to be on PATH.
> +  preCheck = ''
> +    export PATH=$PATH:$out/bin
> +    ${python3.interpreter} -m tests.generate

```suggestion
    ${python.interpreter} -m tests.generate
```
