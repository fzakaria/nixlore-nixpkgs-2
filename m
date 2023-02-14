From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.seaborn: fix sandboxless build
Date: Tue, 14 Feb 2023 17:13:09 +0000
Message-ID: <216254.rc1106119276@nixpkgs.nixlore.dev>
In-Reply-To: <216254.rc1105625647@nixpkgs.nixlore.dev>
References: <216254@nixpkgs.nixlore.dev> <216254.rc1105625647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216254#discussion_r1106119276
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seaborn/default.nix b/pkgs/development/python-modules/seaborn/default.nix
> @@ -49,8 +50,16 @@ buildPythonPackage rec {
> [...]
> +    # Requires internet connection, and, when it's available without darwin
> +    # sandbox, throws:
> +    #   OSError: [Errno 30] Read-only file system: '/homeless-shelter'
> +    "test_load_dataset_string_error"
>    ];
>  
> +  # Avoid using MacOSX backend to prevent crashing in darwin sandbox
> +  ${if stdenv.isDarwin then "MPLBACKEND" else null}="Agg";

Although opinionated, overriding `null` in the `mkDerivation rec` scope just seems odd to me. Imagine if we could do

```
  src = fetchurl {
    url = null;
    hash = "sha256-...";
  };
  null = "https://...";
```

Instead, does `MPLBACKEND = if stdenv.isDarwin then "Agg" else null;` work?
