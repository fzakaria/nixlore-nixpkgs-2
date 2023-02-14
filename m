From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.seaborn: fix sandboxless build
Date: Tue, 14 Feb 2023 20:25:22 +0000
Message-ID: <216254.rc1106334371@nixpkgs.nixlore.dev>
In-Reply-To: <216254.patch.1a49f519488b@nixpkgs.nixlore.dev>
References: <216254@nixpkgs.nixlore.dev> <216254.patch.1a49f519488b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216254#discussion_r1106334371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seaborn/default.nix b/pkgs/development/python-modules/seaborn/default.nix
> @@ -49,8 +49,16 @@ buildPythonPackage rec {
>    ] ++ lib.optionals (!stdenv.hostPlatform.isx86) [
>      # overly strict float tolerances
>      "TestDendrogram"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # Requires internet connection, and, when it's available without darwin
> +    # sandbox, throws:
> +    #   OSError: [Errno 30] Read-only file system: '/homeless-shelter'

```suggestion
    # Requires internet connection
```
The sandbox should always be enabled, __darwinAllowLocalNetworking is an exception for local networking, but this error can easily be fixed with ``export HOME=$(mktemp -d)``
