From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.33.0 -> 0.34.0
Date: Fri, 30 Sep 2022 18:06:23 +0000
Message-ID: <193341.c1263868321@nixpkgs.nixlore.dev>
In-Reply-To: <193341@nixpkgs.nixlore.dev>
References: <193341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193341#issuecomment-1263868321
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to hear that @andresilva and @IvarWithoutBones. Mind sharing some details about your environment/setup (os, distrib, etc.)?

Thanks for the quick reply. I'm personally on an `x86_64-linux` machine running NixOS rev f586d35a11ec07ced41d9d62c125c6ca0006141f with kernel 5.19.11. Not sure what other information would be useful.

I imagine its the same issue on any other NixOS installation, but just in case, heres the commit from my dotfiles which should allow you to reproduce the issue when building the `nixosConfigurations.nixos-pc` flake output: https://github.com/IvarWithoutBones/dotfiles/commit/9cd8fc283a3a77e71903eb26e1d4914cae94cef4. 

I have an overlay to revert this PR, figured id share it here as overriding `buildGoModule` derivations is a bit of  a pain:
```nix
  fzf =
    let
      version = "0.33.0";
      src = fetchFromGitHub {
        owner = "junegunn";
        repo = "fzf";
        rev = version;
        sha256 = "sha256-3ZRU5fyb9fG09hG5RkajUW9fl3ukRLN3md+J6O6HosE=";
      };
      vendorSha256 = "sha256-U9cttigqzyy+kQ0YJoV0/2tZJHipNgSSkZyuXGVLoPw=";
    in
    callPackage "${path}/pkgs/tools/misc/fzf" {
      buildGoModule = args: buildGoModule (args // {
        inherit src version vendorSha256;
      });
    };
```
