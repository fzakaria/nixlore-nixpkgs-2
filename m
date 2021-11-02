From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-provider-libvirt: 0.6.3 -> 0.6.11
Date: Tue, 02 Nov 2021 18:40:09 +0000
Message-ID: <141779.rc741370159@nixpkgs.nixlore.dev>
In-Reply-To: <141779.patch.74626ea48e41@nixpkgs.nixlore.dev>
References: <141779@nixpkgs.nixlore.dev> <141779.patch.74626ea48e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141779#discussion_r741370159
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
> @@ -48,7 +40,9 @@ buildGoPackage rec {
>  
>    # Terraform allow checking the provider versions, but this breaks
>    # if the versions are not provided via file paths.
> -  postBuild = "mv go/bin/terraform-provider-libvirt{,_v${version}}";
> +  postBuild = "mv $GOPATH/bin/terraform-provider-libvirt{,_v${version}}";

I had to also add the following changes for terraform to find this provider in the registry:

```suggestion
  postBuild = "mv $GOPATH/bin/terraform-provider-libvirt{,_v${version}}";
  
  ldflags = [ "-X main.version=${version}" ];
  passthru.provider-source-address = "registry.terraform.io/dmacvicar/libvirt";
```
