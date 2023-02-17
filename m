From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.seaborn: fix sandboxless build
Date: Fri, 17 Feb 2023 19:39:45 +0000
Message-ID: <216254.rc1110272596@nixpkgs.nixlore.dev>
In-Reply-To: <216254.rc1106334371@nixpkgs.nixlore.dev>
References: <216254@nixpkgs.nixlore.dev> <216254.rc1106334371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216254#discussion_r1110272596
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

Then we should still drop the second part of the comment because it suggests that the error is not easily fixable which it is.
