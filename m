From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Thu, 29 Apr 2021 01:45:26 +0000
Message-ID: <93327.c828888445@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-828888445
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I want to install Terraform 0.11.14 and Terraform 0.14.X and then switch between them... how do I do that?

This sounds like a perfect case for Nix (you don't need NixOS). Multiple versions of terraform are maintained in nixpkgs, except it looks like 0.11 was dropped recently, so you'll have to reach back for that.

Install nix, install direnv, and then put this in a `shell.nix` in the directory with your terraform 0.14:

```
{ pkgs ? import (fetchTarball {
    # first commit with 0.14.11, but this could be any commit on nixpkgs-unstable
    url = "https://github.com/NixOS/nixpkgs/archive/3dd11611cfb92fb24f9ec65b8c16927893e3a81b.tar.gz";
    sha256 = "01xra6zv4lsjynv67cvwds9w4i1gbnvy9sab3yv1v0ip6zyc46mn";
  }) { } }:
with pkgs;
mkShell {
  buildInputs = [
    (terraform_0_14.withPlugins (tp: [
      tp.aws
    ]))
  ];
}
```

(add whatever plugins you need). Also put `use nix` in `.envrc` for direnv.

Then put this in your directory with terraform 0.11:

```
{ pkgs ? import (fetchTarball {
    # last commit with 0.11
    url = "https://github.com/NixOS/nixpkgs/archive/209bdc8ddf9693c1ce67a643da4075a3a12eb427.tar.gz";
    sha256 = "0jirbavwdh4hq04bfw6fi7mx6fv4al27lksbmb16sq90dksk3wh0";
  }) { } }:
with pkgs;
mkShell {
  buildInputs = [
    (terraform_0_11.withPlugins (tp: [
      tp.aws
    ]))
  ];
}
```

I found those commits by looking here: https://github.com/NixOS/nixpkgs/commits/nixpkgs-unstable/pkgs/applications/networking/cluster/terraform/default.nix
(and then using nix-prefetch-url to get the hashes)

When using `terraform_0_x.withPlugins`, that will provide a single packaged version of all the plugins you list (built as of the same commit as terraform itself), and terraform will use that one preferentially, as long as your provider version specifier in your terraform matches that one. If it doesn't, it'll try to download the provider and nix will no longer be able to provide any guarantees about reproducibility (but terraform may provide some).

---

I haven't used asdf so I can't compare to that. It might be simpler for this case. I'd say the benefit of Nix is that you can manage literally anything on your system in the same way, once you learn how (which is admittedly not easy).
