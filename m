From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Tue, 03 Nov 2020 11:17:20 +0000
Message-ID: <99198.c721055046@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-721055046
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@voobscout the snippet below, to execute in the `nix repl`, will output the provider definition in `nix` and will have to be adapted to `HCL` in your `main.tf`

```
$ nix repl
:l https://api.github.com/repos/nixos/nixpkgs/tarball/master

providers = (lib.getAttrs
  ["null" "helm" "vultr" "digitalocean" "kubernetes"]
  pkgs.terraform-providers)

required_providers = lib.mapAttrs (name: plugin: {
  version = plugin.version;
  source = plugin.provider-source-address or "nixpkgs/${name}";
}) providers

:p { terraform = { inherit required_providers; }; }
```

This is highlighting an improvement I have been meaning to make, to include the provider declaration snippet in the package description (much like on the Terraform registry - screenshot below).

![image](https://user-images.githubusercontent.com/1334474/97978467-814cf800-1dc5-11eb-9099-618624cf376e.png)
