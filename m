From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Add a massive test and do a slight refactor
Date: Sat, 11 Dec 2021 14:36:08 +0000
Message-ID: <149837.rc767160288@nixpkgs.nixlore.dev>
In-Reply-To: <149837.patch.efcdc01d629b@nixpkgs.nixlore.dev>
References: <149837@nixpkgs.nixlore.dev> <149837.patch.efcdc01d629b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149837#discussion_r767160288
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -3,21 +3,138 @@
> [...]
>      };
>    };
>  
> -  testScript = {nodes, ...}: let
> +  testScript = { nodes, ... }: let
>      originalSystem = nodes.machine.config.system.build.toplevel;
>      otherSystem = nodes.other.config.system.build.toplevel;
> +    machine = nodes.machine.config.system.build.toplevel;

If I'm not missing anything we don't need both `originalSystem` and `machine` but feel free to ignore this nitpick.
