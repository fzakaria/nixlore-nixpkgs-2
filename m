From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.cloudfoundry: init at 0.12.4
Date: Wed, 28 Oct 2020 10:49:11 +0000
Message-ID: <99960.r518534366@nixpkgs.nixlore.dev>
In-Reply-To: <99960@nixpkgs.nixlore.dev>
References: <99960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99960#pullrequestreview-518534366
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested :heavy_check_mark: 

```hcl
# terraform 0.13
# main.tf
terraform {
  required_providers {
    cloudfoundry = {
      source = "cloudfoundry-community/cloudfoundry"
      version = "0.12.6"
    }
  }
}

provider "cloudfoundry" {}
```

```
[nix-shell:~/.cache/nixpkgs-review/pr-99960-2]$ nix-shell -p 'terraform_0_13.withPlugins(p: [p.cloudfoundry])'
these derivations will be built:
  /nix/store/26y1kv0wqc6mfp873yg0z52fyfq8djak-terraform-0.13.5.drv
building '/nix/store/26y1kv0wqc6mfp873yg0z52fyfq8djak-terraform-0.13.5.drv'...
[nix-shell:~/.cache/nixpkgs-review/pr-99960-2]$ terraform init

Initializing the backend...

Initializing provider plugins...
- Finding cloudfoundry-community/cloudfoundry versions matching "0.12.6"...
- Installing cloudfoundry-community/cloudfoundry v0.12.6...
- Installed cloudfoundry-community/cloudfoundry v0.12.6 (unauthenticated)

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.
```

Reviewed-by: timstott <timstott@users.noreply.github.com>
