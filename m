From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r128gain: add unfree derivation to download test files
Date: Tue, 27 Apr 2021 11:19:00 +0000
Message-ID: <120788.rc621112076@nixpkgs.nixlore.dev>
In-Reply-To: <120788.patch.2a8a16dc08c2@nixpkgs.nixlore.dev>
References: <120788@nixpkgs.nixlore.dev> <120788.patch.2a8a16dc08c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120788#discussion_r621112076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/r128gain/default.nix b/pkgs/applications/audio/r128gain/default.nix
> @@ -31,9 +35,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>    checkInputs = with python3Packages; [ requests sox ];
>  
> -  # Testing downloads media files for testing, which requires the
> -  # sandbox to be disabled.
> -  doCheck = false;
> +  # Testing downloads unredistributable media files for testing.
> +  inherit doCheck;
> +  ${if doCheck then "TEST_DL_CACHE_DIR" else null} = testCache;

```suggestion
  TEST_DL_CACHE_DIR = if doCheck then testCache else null;
```
