From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: removing terraform dependency
Date: Fri, 13 Nov 2020 08:47:59 +0000
Message-ID: <103670.c726624166@nixpkgs.nixlore.dev>
In-Reply-To: <103670@nixpkgs.nixlore.dev>
References: <103670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103670#issuecomment-726624166
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
❯ nixpkgs-review pr 103670
[nix-shell:~/Sources/*/s3]$ terragrunt init
...
Initializing the backend...

Initializing provider plugins...
- terraform.io/builtin/terraform is built in to Terraform
- Finding hashicorp/aws versions matching "~> 2.25"...
- Installing hashicorp/aws v2.65.0...
- Installed hashicorp/aws v2.65.0 (unauthenticated)

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

[nix-shell:~/Sources/*/s3]$ cat terragrunt.hcl
include {
  path = find_in_parent_folders()
}

dependencies {
  paths = ["../iam"]
}
```
