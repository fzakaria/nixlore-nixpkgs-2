From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Sun, 22 Nov 2020 18:00:18 +0000
Message-ID: <99198.c731785367@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-731785367
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry to confuse, I had correct versions.tf, was just copy pasting from your comment before posting my comment:

```console
- Finding hashicorp/kubernetes versions matching ">= 1.11.1"...

Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider
hashicorp/kubernetes: provider registry.terraform.io/hashicorp/kubernetes was
not found in any of the search locations

- /nix/store/cfldgk8hx5zfc3nzij52h149q6l1bnns-terraform-0.13.5/plugins

[terragrunt] 2020/11/22 19:58:44 Hit multiple errors:
exit status 1

❯ cat versions.tf
terraform {
  required_providers {
    kubernetes = {
      source = "nixpkgs/kubernetes"
    }
  }
}

❯ cat .terraform/plugins/registry.terraform.io/nixpkgs/kubernetes/1.11.3/linux_amd64/terraform-provider-kubernetes_v1.11.3
#!/nix/store/y0sw8sxkr7kwlsndwixyf4s4snlfhjh1-bash-4.4-p23/bin/bash
exec /nix/store/cx3k25sc0bvsw0im70gwl8m6yf8g9vng-terraform-provider-kubernetes-1.11.3/bin/terraform-provider-kubernetes_v1.11.3 "$@"
```

provider appears to be there, though i'm not sure yet why it does fail to initialize.
