From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: remove buildGoPackage
Date: Mon, 03 Jan 2022 11:19:37 +0000
Message-ID: <153312.rc777418627@nixpkgs.nixlore.dev>
In-Reply-To: <153312.patch.05201976c3aa@nixpkgs.nixlore.dev>
References: <153312@nixpkgs.nixlore.dev> <153312.patch.05201976c3aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153312#discussion_r777418627
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -27,25 +25,9 @@ let
> [...]
> -      postBuild = "mv $NIX_BUILD_TOP/go/bin/${data.repo}{,_v${data.version}}";
> -      passthru = data;
> -    };
> -
>    # Our generic constructor to build new providers
>    mkProvider = attrs:
> -    (if (lib.hasAttr "vendorSha256" attrs) then buildWithGoModule else buildWithGoPackage)
> +    (if (lib.hasAttr "vendorSha256" attrs) then buildWithGoModule else throw /* added 2022/01 */ "switch to `buildGoModule`")

```suggestion
    (if (lib.hasAttr "vendorSha256" attrs) then buildWithGoModule else throw /* added 2022/01 */ "vendorSha256 missing: please use `buildGoModule`")
```
