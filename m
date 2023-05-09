From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: build using gcc11Stdenv
Date: Tue, 09 May 2023 08:25:10 +0000
Message-ID: <230827.rc1188302385@nixpkgs.nixlore.dev>
In-Reply-To: <230827.patch.38a03e164e87@nixpkgs.nixlore.dev>
References: <230827@nixpkgs.nixlore.dev> <230827.patch.38a03e164e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230827#discussion_r1188302385
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6836,6 +6836,8 @@ with pkgs;
>  
>    dmd = callPackage ../development/compilers/dmd {
>      inherit (darwin.apple_sdk.frameworks) Foundation;
> +    # https://github.com/NixOS/nixpkgs/pull/206907#issuecomment-1527034123
> +    stdenv = gcc11Stdenv;

```suggestion
    stdenv = if stdenv.isLinux then gcc11Stdenv else stdenv;
```

Forgot the darwin stuff.
