From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zsh prefers completions shipped with Zsh over completions shipped with installed packages
Date: Mon, 24 Oct 2022 15:21:01 +0000
Message-ID: <197502.c1289201444@nixpkgs.nixlore.dev>
In-Reply-To: <197502@nixpkgs.nixlore.dev>
References: <197502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197502#issuecomment-1289201444
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp I don’t quite get it, yet. It looks like you are correct that the reproduction steps are insufficient because of the mulit-output situation. However, if you extend the reproducer accordingly, you should notice that Zsh will still not use completions provided by the curl package (and the code makes it clear why this is the case). Could you confirm, e.g., via `nixos-shell --flake .\#vm`?

```nix
  {
    outputs = { nixpkgs, ... }:
      let
        lib = nixpkgs.lib;
        module = { pkgs, ... }: {
          environment.systemPackages = [ pkgs.curl.out ];
          programs.zsh = {
            enable = true;
            enableCompletion = true;
          };
        };
      in
      {
        nixosConfigurations.vm = lib.makeOverridable lib.nixosSystem {
          modules = [ module ];
          system = "x86_64-linux";
        };
      };
  }
```

You should be able to verify that there will be two completion functions that appear in directories listed on fpath:

1. `/nix/store/$NARHASH-zsh-5.8.1/share/zsh/5.8.1/functions/_curl` which ships with Zsh and has only limited functionality
2. `/run/current-system/sw/share/zsh/site-functions/_curl` which comes from curl.out and is linked into the system environment.

Due to the way the fpath is constructed by the NixOS Zsh module, Zsh will prefer the limited curl completions that ship with Zsh over completions that ship with the curl package. (And of course this holds for any package that ships completions that extend those that come with Zsh).

IMHO completions from individual packages should always be preferred and hence should precede the initial Zsh fpath. Do you agree?
