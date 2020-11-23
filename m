From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Mon, 23 Nov 2020 11:09:04 +0000
Message-ID: <99198.c732092639@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-732092639
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i did edit also eks module:

```console
❯ cat .terraform/modules/eks/versions.tf
terraform {
  required_providers {
    kubernetes = {
      source = "nixpkgs/kubernetes"
    }
  }
}
```

and did this trick:

```console
terragrunt state replace-provider registry.terraform.io/hashicorp/kubernetes nixpkgs/kubernetes
```

which is incredibly _ugly_.

now it initiates fine:

```console
Initializing modules...

Initializing the backend...

Initializing provider plugins...
- Using previously-installed hashicorp/external v2.0.0
- terraform.io/builtin/terraform is built in to Terraform
- Using previously-installed hashicorp/template v2.2.0
- Using previously-installed hashicorp/local v2.0.0
- Using previously-installed hashicorp/random v3.0.0
- Using previously-installed nixpkgs/kubernetes v1.11.3
- Using previously-installed hashicorp/null v3.0.0
- Using previously-installed hashicorp/aws v2.65.0

The following providers do not have any version constraints in configuration,
so the latest version was installed.

To prevent automatic upgrades to new major versions that may contain breaking
changes, we recommend adding version constraints in a required_providers block
in your configuration, with the constraint strings suggested below.

* hashicorp/external: version = "~> 2.0.0"
* hashicorp/local: version = "~> 2.0.0"
* hashicorp/null: version = "~> 3.0.0"
* hashicorp/random: version = "~> 3.0.0"
* hashicorp/template: version = "~> 2.2.0"

Terraform has been successfully initialized!
```
