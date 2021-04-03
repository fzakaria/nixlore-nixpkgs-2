From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.2.2 -> 1.3.0
Date: Sat, 03 Apr 2021 17:38:24 +0000
Message-ID: <118419.rc606690182@nixpkgs.nixlore.dev>
In-Reply-To: <118419.r627474078@nixpkgs.nixlore.dev>
References: <118419@nixpkgs.nixlore.dev> <118419.r627474078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118419#discussion_r606690182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -7,15 +7,27 @@
> [...]
> +    sha256 = "sha256-gvr+VpoacmwQlP5gT4MnfmKdACZWJduVMIpR0YRzseg=";
>    };
>  
> +  patches = [
> +    # Fix cmake error: `Failed to find clang++`
> +    # https://github.com/ispc/ispc/pull/2055
> +    (fetchpatch {
> +      url = "https://github.com/ispc/ispc/pull/2055/commits/338119b2f4e11fcf0b0852de296c320928e572a2.patch";

```suggestion
      url = "https://github.com/erictapen/ispc/commit/338119b2f4e11fcf0b0852de296c320928e572a2.patch";
```
