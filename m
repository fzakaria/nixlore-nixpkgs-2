From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.gitlab: 2.9.0 -> 3.1.0
Date: Fri, 13 Nov 2020 07:50:04 +0000
Message-ID: <103632.c726582091@nixpkgs.nixlore.dev>
In-Reply-To: <103632@nixpkgs.nixlore.dev>
References: <103632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103632#issuecomment-726582091
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
/tmp/gitlab-provider
❯ cat versions.tf
terraform {
  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "3.1.0"
    }
  }
}

/tmp/gitlab-provider
❯ nix-shell -I nixpkgs=$HOME/Sources/GitHub/nixpkgs -p 'terraform_0_13.withPlugins (p: with p; [gitlab])' --command "terraform init"                                                                                                       <<<

Initializing the backend...

Initializing provider plugins...
- Finding gitlabhq/gitlab versions matching "3.1.0"...
- Installing gitlabhq/gitlab v3.1.0...
- Installed gitlabhq/gitlab v3.1.0 (unauthenticated)

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

/tmp/gitlab-provider
❯ cat .terraform/plugins/selections.json
{
  "registry.terraform.io/gitlabhq/gitlab": {
    "hash": "h1:kxiwFkz+/Qs6hk8c0APZtk24I+8eIRwwxaYm2P+uCp4=",
    "version": "3.1.0"
  }
}%

/tmp/gitlab-provider
❯ ls -alh .terraform/plugins/registry.terraform.io/gitlabhq/gitlab/3.1.0/linux_amd64
lrwxrwxrwx 1 sevenfourk users 124 Nov 13 09:47 .terraform/plugins/registry.terraform.io/gitlabhq/gitlab/3.1.0/linux_amd64 -> /nix/store/mf8bmly8iyhrcak0j4iqykh3jzq6fm36-terraform-0.13.5/plugins/registry.terraform.io/gitlabhq/gitlab/3.1.0/linux_amd64

/tmp/gitlab-provider
❯
```
