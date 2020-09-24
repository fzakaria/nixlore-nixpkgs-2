From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terraform 0.13 providers update strategy
Date: Thu, 24 Sep 2020 13:49:12 +0000
Message-ID: <98652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98652
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Terraform 0.13 introduces a new backwards incompatible filesystem layout for providers ([terraform 0.13 upgrade guides](https://www.terraform.io/upgrade-guides/0-13.html#new-filesystem-layout-for-local-copies-of-providers)). As a result none of the [providers defined in nixpkgs](https://github.com/nixos/nixpkgs/tree/012b501a12d140953355c311c7319883f5e71105/pkgs/applications/networking/cluster/terraform-providers/default.nix) work with terraform 0.13.

There are several options available to resolve this and wanted to consult with the community.

1.  Support Terraform 0.13 only
    Update providers to the latest version and adapt the [terraform-provider derivation](https://github.com/nixos/nixpkgs/tree/012b501a12d140953355c311c7319883f5e71105/pkgs/applications/networking/cluster/terraform-providers/default.nix) to the new filesystem layout.
    
    This is the simplest approach but previous terraform versions won&rsquo;t be able to use the modules.

2.  Support Terraform 0.13 and 0.12
    Introduce two distinct sets of `terraform-provider` to support both terraform versions.
    
    This approach is more involved but provides extended support for previous versions. It has the advantage to incrementally move providers to 0.13 as the [special providers](https://github.com/nixos/nixpkgs/tree/012b501a12d140953355c311c7319883f5e71105/pkgs/applications/networking/cluster/terraform-providers/default.nix) maybe more complex to port.
    
**Upgrade to 0.13 notes**

Plugins directory filesystem layout different
```
# 0.12
plugins_dir/terraform-provider-aws_v3.7.0

# 0.13
plugins_dir/registry.terraform.io/hashicorp/aws/3.7.0/linux_amd64/terraform-provider-aws_v3.7.0
```

The provider [data](https://github.com/nixos/nixpkgs/tree/012b501a12d140953355c311c7319883f5e71105/pkgs/applications/networking/cluster/terraform-providers/data.nix) file for 0.13 providers may have to be extended with `provider-source-address` to compute the filesystem path.
```diff
aws =
  {
    owner   = "terraform-providers";
    repo    = "terraform-provider-aws";
    rev     = "v2.65.0";
    version = "2.65.0";
    sha256  = "005vs1qd6payicxldc9lr4w6kzr58xw9b930j52g1q7hlddl5mbb";
+    provider-source-address = "registry.terraform.io/hashicorp/aws";
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98652
