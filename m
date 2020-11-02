From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Mon, 02 Nov 2020 15:09:20 +0000
Message-ID: <99198.c720529819@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-720529819
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please look into it again.
shell.nix:
```nix
let
  pkgs = import (builtins.fetchTarball "https://api.github.com/repos/nixos/nixpkgs/tarball/master") { };
in
pkgs.mkShell {
  buildInputs = [
    (pkgs.terraform_0_13.withPlugins (p: [
      p.null
      p.helm
      p.vultr
      p.digitalocean
      p.kubernetes
    ]))
  ];
}
```
```bash
nix-shell --run "terraform init"
```
produces:
```
Initializing the backend...

Initializing provider plugins...
- Using previously-installed hashicorp/null v2.1.2
- Using previously-installed hashicorp/helm v1.2.2
- Finding latest version of hashicorp/kubernetes...
- Finding latest version of hashicorp/digitalocean...
- Finding latest version of hashicorp/vultr...

Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider
hashicorp/kubernetes: provider registry.terraform.io/hashicorp/kubernetes was
not found in any of the search locations

- /nix/store/6bgi4zxw3xvpni361hs8l7xf9d33cy3d-terraform-0.13.5/plugins


Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider
hashicorp/digitalocean: provider registry.terraform.io/hashicorp/digitalocean
was not found in any of the search locations

- /nix/store/6bgi4zxw3xvpni361hs8l7xf9d33cy3d-terraform-0.13.5/plugins


Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider
hashicorp/vultr: provider registry.terraform.io/hashicorp/vultr was not found
in any of the search locations

- /nix/store/6bgi4zxw3xvpni361hs8l7xf9d33cy3d-terraform-0.13.5/plugins
```

looking at *plugins/registry.terraform.io*, we find 2 dirs - **hashicorp** and **nixpkgs**.
```bash
ls /nix/store/6bgi4zxw3xvpni361hs8l7xf9d33cy3d-terraform-0.13.5/plugins/registry.terraform.io/
# dr-xr-xr-x 3 root 3 Jan  1  1970 helm/
# dr-xr-xr-x 3 root 3 Jan  1  1970 null/
```
Not found plugins ended up in *plugins/registry.terraform.io/nixpkgs*:
```bash
ls /nix/store/6bgi4zxw3xvpni361hs8l7xf9d33cy3d-terraform-0.13.5/plugins/registry.terraform.io/nixpkgs
# dr-xr-xr-x 3 root 3 Jan  1  1970 digitalocean/
# dr-xr-xr-x 3 root 3 Jan  1  1970 kubernetes/
# dr-xr-xr-x 3 root 3 Jan  1  1970 vultr/
```
