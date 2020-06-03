From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotools: update comments regarding gopls
Date: Wed, 03 Jun 2020 09:08:24 +0000
Message-ID: <89372.rc434421167@nixpkgs.nixlore.dev>
In-Reply-To: <89372.patch.79e055eb3b70@nixpkgs.nixlore.dev>
References: <89372@nixpkgs.nixlore.dev> <89372.patch.79e055eb3b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89372#discussion_r434421167
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
> @@ -11,12 +11,16 @@ buildGoModule rec {
> [...]
>  
> -  # Build of golang.org/x/tools/gopls fails with:
> -  #   can't load package: package golang.org/x/tools/gopls: unknown import path "golang.org/x/tools/gopls": cannot find module providing package golang.org/x/tools/gopls
> -  # That is most probably caused by golang.org/x/tools/gopls containing a separate Go module.
> -  # In order to fix this, we simply remove the module.
> -  # Note that build of golang.org/x/tools/cmd/gopls provides identical binary as golang.org/x/tools/gopls.
> -  # See https://github.com/NixOS/nixpkgs/pull/64335.
> +  # The gopls folder has its own module definition which causes a build failure.

```suggestion
  # The gopls folder contains a Go submodule which causes a build failure.
```
