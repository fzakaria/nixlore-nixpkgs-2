From: "clemak27" <clemak27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.5.4 -> 5.0.2
Date: Sat, 22 Apr 2023 22:15:31 +0000
Message-ID: <224075.rc1174472147@nixpkgs.nixlore.dev>
In-Reply-To: <224075.patch.86a6243b9885@nixpkgs.nixlore.dev>
References: <224075@nixpkgs.nixlore.dev> <224075.patch.86a6243b9885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224075#discussion_r1174472147
X-GitHub-Login: clemak27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -15,14 +15,12 @@ buildGoModule rec {
> [...]
>      repo = pname;
>      rev = "kustomize/v${version}";
> -    sha256 = "sha256-7Ode+ONgWJRNSbIpvIjhuT+oVvZgJfByFqS/iSUhcXw=";
> +    hash = "sha256-wVdB9fTLYg7Ma0dRgDt7X7ncN0+04DyT8kp2+/aQ018=";
>    };
>  
>    # avoid finding test and development commands
>    modRoot = "kustomize";

Hello

I wanted to try this out and encountered the same issues as already mentioned. Not having a `vendorHash` makes the build fail instantly while adding any `vendorHash` leads to the error mentioned in https://github.com/NixOS/nixpkgs/pull/224075#issuecomment-1500060585.

I found this issue https://github.com/NixOS/nixpkgs/issues/203039 that seems to be the reason for this (kustomize uses go workspaces as well)

I set `proxyVendor = true;`, set the `vendorHash` to `""`, replaced it with the actual hash after trying to build it and ended up with this code that works for me:

```suggestion
  proxyVendor = true;
  vendorHash = "sha256-E7DRRf/izgFQhwSKT3NyG+5gwVOd+y3gzC4Q0aWZbVE=";
```


I just don't know if thats an ideal solution :man_shrugging:
