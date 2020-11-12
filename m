From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform/terragrunt packaging: terragrunt would still download all the plugins/providers
Date: Thu, 12 Nov 2020 18:04:50 +0000
Message-ID: <103631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103631
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
so i want to install say terraform_0_13.withPlugins and i would also want to add terragrunt to that. i suspect that terragrunt would pickup on my version of terraform: terraform_0_13, not "terraform".

though, actually terragrunt triggers downloading all the providers out there, which is more than frustrating.

### Steps to reproduce
```nix
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    terragrunt

    (terraform_0_13.withPlugins (p: [
      p.aws
    ]))
  ];
}
```

any to omit downloading all the plugins/providers?
any way to pin say terraform version by the means of overriding or something, not to use overlays or own packaging?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103631
