From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 18:54:08 +0000
Message-ID: <172366.rc869582764@nixpkgs.nixlore.dev>
In-Reply-To: <172366.patch.3c77d361b5e8@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.patch.3c77d361b5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869582764
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -783,30 +783,7 @@ with pkgs;
> [...]
> -        };
> -      } script;
> -  in
> -    lib.makeOverridable f {
> -      cc = stdenv.cc;
> -      sanitizers = [ ];
> -    };
> +  makeBinaryWrapper = callPackage ../build-support/setup-hooks/make-binary-wrapper {};

Another nit.

```suggestion
  makeBinaryWrapper = callPackage ../build-support/setup-hooks/make-binary-wrapper { };
```
