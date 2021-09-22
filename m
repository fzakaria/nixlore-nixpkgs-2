From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.teleport: init at 7.3.0
Date: Wed, 22 Sep 2021 20:18:49 +0000
Message-ID: <138972.rc714279451@nixpkgs.nixlore.dev>
In-Reply-To: <138972.patch.9d128da59b2d@nixpkgs.nixlore.dev>
References: <138972@nixpkgs.nixlore.dev> <138972.patch.9d128da59b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138972#discussion_r714279451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +  vendorSha256 = null;
> +
> +  sourceRoot = "source/terraform";
> +
> +  # Terraform allow checking the provider versions, but this breaks
> +  # if the versions are not provided via file paths.
> +  postBuild = "mv $NIX_BUILD_TOP/go/bin/{terraform,terraform-provider-teleport_v${version}}";

```suggestion
  postBuild = ''
    mv $NIX_BUILD_TOP/go/bin/{terraform,terraform-provider-teleport_v${version}}
  '';
```
