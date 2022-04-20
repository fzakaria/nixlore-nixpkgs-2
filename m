From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] richgo: enable tests
Date: Wed, 20 Apr 2022 14:02:20 +0000
Message-ID: <169061.rc854175550@nixpkgs.nixlore.dev>
In-Reply-To: <169061.patch.925554648196@nixpkgs.nixlore.dev>
References: <169061@nixpkgs.nixlore.dev> <169061.patch.925554648196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169061#discussion_r854175550
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/richgo/default.nix b/pkgs/development/tools/richgo/default.nix
> @@ -13,10 +13,12 @@ buildGoModule rec {
> [...]
>  
> -  doCheck = false;
> -
>    subPackages = [ "." ];
>  
> +  postCheck = ''
> +    go test -v --race ./...
> +  '';

Rather than re-defining go test with none of the extra flags handled by buildGoModule I do this

```suggestion
  # Feed in all tests for testing
  # This is because subPackages above limits what is built to just what we
  # want but also limits the tests
  preCheck = ''
    unset subPackages
  '';
```

maybe double check if `subPackages = [ "." ];` is a good idea or if `excludePackages` would be more appropriate
