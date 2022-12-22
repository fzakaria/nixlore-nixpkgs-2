From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Thu, 22 Dec 2022 16:24:00 +0000
Message-ID: <207187.rc1055631685@nixpkgs.nixlore.dev>
In-Reply-To: <207187.r1227919308@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.r1227919308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r1055631685
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/legacy.nix b/nixos/lib/testing/legacy.nix
> @@ -3,23 +3,14 @@ let
> [...]
>    config = {
> -    nodes = mkIf options.machine.isDefined (
> -      lib.warn
> -        "In test `${config.name}': The `machine' attribute in NixOS tests (pkgs.nixosTest / make-test-python.nix / testing-python.nix / makeTest) is deprecated. Please set the equivalent `nodes.machine'."
> -        { inherit (config) machine; }
> -    );
>    };
>  }

This entire file can be simplified to just

```nix
{ lib, ... }: {
  imports = [
    ../../modules/misc/assertions.nix
    (lib.mkRenamedOptionModule [ "machine" ] [ "nodes" "machine" ])
  ];
}
```
