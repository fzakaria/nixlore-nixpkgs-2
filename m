From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotools: update comments regarding gopls
Date: Fri, 11 Sep 2020 09:06:52 +0000
Message-ID: <89372.rc486885502@nixpkgs.nixlore.dev>
In-Reply-To: <89372.rc434422498@nixpkgs.nixlore.dev>
References: <89372@nixpkgs.nixlore.dev> <89372.rc434422498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89372#discussion_r486885502
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
> @@ -11,12 +11,16 @@ buildGoModule rec {
> [...]
> -  # In order to fix this, we simply remove the module.
> -  # Note that build of golang.org/x/tools/cmd/gopls provides identical binary as golang.org/x/tools/gopls.
> -  # See https://github.com/NixOS/nixpkgs/pull/64335.
> +  # The gopls folder has its own module definition which causes a build failure.
> +  # Given that, we can't have the gopls binary be part of the gotools
> +  # derivation.
> +  #
> +  # We have a seperate derivation to build the gopls tool.

```suggestion
  # The attribute "gopls" provides the gopls binary.
```
