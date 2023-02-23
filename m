From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytapo: 2.9.2 -> 3.1.6
Date: Thu, 23 Feb 2023 23:04:15 +0000
Message-ID: <217847.rc1116338240@nixpkgs.nixlore.dev>
In-Reply-To: <217847.patch.c5d30c172291@nixpkgs.nixlore.dev>
References: <217847@nixpkgs.nixlore.dev> <217847.patch.c5d30c172291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217847#discussion_r1116338240
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtp/default.nix b/pkgs/development/python-modules/rtp/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-xUfI8lQD/EhA4NrE4y+KHlie+wwBWkYkDqFLVWKwOzA=";
> +  };
> +
> +  buildInputs = [
> +    mypy
> +    hypothesis
> +  ];

```suggestion
  nativeCheckInputs = [
    hypothesis
    unittestCheckHook
  ];
```
We don't want to run mypy tests because upstream is responsible for making those work. We only need to make sure the package works correctly with the dependencies we have packaged.
