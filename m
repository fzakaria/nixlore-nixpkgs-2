From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Warn about options without type
Date: Thu, 09 Dec 2021 19:49:34 +0000
Message-ID: <127066.c990184429@nixpkgs.nixlore.dev>
In-Reply-To: <127066@nixpkgs.nixlore.dev>
References: <127066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127066#issuecomment-990184429
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR in its current state throws warnings for user-defined options without a type. E.g. with a `config.nix` like
```nix
{ lib, config, ... }: {
  options.foo = lib.mkOption {
    default = "test";
  };

  config = {
    fileSystems."/".device = "/nodev";
    boot.loader.grub.device = "nodev";

    environment.etc.foo.text = config.foo;
  };
}
```
Evaluating it:
```
$ nix-instantiate nixos --arg configuration ./config.nix -A system
trace: warning: Option `foo' defined in `/home/infinisil/src/nixpkgs/config.nix' has no type.
       Please specify a valid types from <nixpkgs/lib/types.nix> or use types.unspecified if there is no appropriate type.
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/iw5i9w8z1z0klb8k9ja5y4iqh4bcy7d0-nixos-system-nixos-22.05pre-git.drv
```
