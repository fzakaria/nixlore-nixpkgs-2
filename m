From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.cloudfoundry: init at 0.12.4
Date: Tue, 27 Oct 2020 16:37:11 +0000
Message-ID: <99960.rc512849576@nixpkgs.nixlore.dev>
In-Reply-To: <99960.patch.43dcab8015af@nixpkgs.nixlore.dev>
References: <99960@nixpkgs.nixlore.dev> <99960.patch.43dcab8015af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99960#discussion_r512849576
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/cloudfoundry/default.nix b/pkgs/applications/networking/cluster/terraform-providers/cloudfoundry/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorSha256 = "01lfsd9aw9w3kr1a2a5b7ac6d8jaij83lhxl4y4qsnjlqk86fbxq";
> +
> +  # needs a running cloudfoundry
> +  doCheck = false;
> +
> +  postInstall = "mv $out/bin/terraform-provider-cloudfoundry{,_v${version}}";
> +

Could we possibly add the `provider-source-address` attribute.

```suggestion
passthru = { provider-source-address = "registry.terraform.io/cloudfoundry-community/cloudfoundry"; };
```

This attribute is used to create a shim for terraform 0.13 compatibility.

https://github.com/nixos/nixpkgs/blob/39e62d5d6e26668a818fdbdae46c4f571447f4e5/pkgs/applications/networking/cluster/terraform/default.nix#L72-L80
