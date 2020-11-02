From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Mon, 02 Nov 2020 19:46:50 +0000
Message-ID: <99198.c720686639@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-720686639
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently you need something like...
```
builtins.toJSON {
  terraform.required_providers = mapAttrs (name: plugin: {
    version = plugin.version;
    source = plugin.provider-source-address or "nixpkgs/${name}";
  }) { inherit (pkgs.terraform.plugins) null helm vultr digitalocean kubernetes; };
}
```

for providers without the source address set, or just:

```
terraform {
  required_providers {
    helm = {
      source = "nixpkgs/helm"
    }
  }
}
```
