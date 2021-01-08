From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.checkly: init at 0.7.1
Date: Fri, 08 Jan 2021 10:32:56 +0000
Message-ID: <107147.rc553865825@nixpkgs.nixlore.dev>
In-Reply-To: <107147.rc550901191@nixpkgs.nixlore.dev>
References: <107147@nixpkgs.nixlore.dev> <107147.rc550901191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107147#discussion_r553865825
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -55,6 +55,7 @@ let
>  
>      # Packages that don't fit the default model
>      ansible = callPackage ./ansible {};
> +    checkly = callPackage ./checkly {};

```building
go/src/github.com/checkly/terraform-provider-checkly/checkly/provider.go:7:2: cannot find package "github.com/checkly/checkly-go-sdk" in any of:
        /nix/store/qvxsh2nxjf598mzfi6hl9dy4qv3698x4-go-1.15.6/share/go/src/github.com/checkly/checkly-go-sdk (from $GOROOT)
        /build/go/src/github.com/checkly/checkly-go-sdk (from $GOPATH)
```

I'm not sure how to mitigate that.
