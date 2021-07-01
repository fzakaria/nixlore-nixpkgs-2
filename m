From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 2021-04-01 -> 2021-06-11, fix 5.13 build
Date: Thu, 01 Jul 2021 20:36:20 +0000
Message-ID: <128790.rc662576785@nixpkgs.nixlore.dev>
In-Reply-To: <128790.patch.60b1a047b724@nixpkgs.nixlore.dev>
References: <128790@nixpkgs.nixlore.dev> <128790.patch.60b1a047b724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128790#discussion_r662576785
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -2,15 +2,23 @@
> [...]
> +    sha256 = "sha256-81IfdYKadKT7vRdkmxzfGo4KHa4UJ8uJ0K6djQCr22U=";
>    };
>  
> +  patches = [
> +    # Linux 5.13 support
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/DisplayLink/evdi/pull/284.patch";
> +      sha256 = "sha256-IjgYhwTG7UYrSN2ZqfTLs27G5n8ZZY5LEH27fF/bF/E=";

this isn't a stable url they are able to push changes. please use a stable url. E.g.
```
https://github.com/DisplayLink/evdi/pull/284/commits/c5f5441d0a115d2cfc8125b8bafaa05b2edc7938.patch
```
