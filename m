From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Fri, 18 Dec 2020 16:10:36 +0000
Message-ID: <97023.c748179398@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-748179398
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at how the [minecraft test is defined](https://github.com/NixOS/nixpkgs/blob/9e6737710c4fb2613850e699178b23d54f1a3261/nixos/tests/minecraft.nix#L5-L15), it makes sense:
```nix
{
  nodes.client = { nodes, ... }:
      let user = nodes.client.config.users.users.alice;
      in {
        imports = [ ./common/user-account.nix ./common/x11.nix ];

        environment.systemPackages = [ pkgs.minecraft ];

        nixpkgs.config.allowUnfree = true;

        test-support.displayManager.auto.user = user.name;
      };
}
```

`nodes` are defined to be the final system config of all defined nodes, [here](https://github.com/NixOS/nixpkgs/blob/9e6737710c4fb2613850e699178b23d54f1a3261/nixos/lib/build-vms.nix#L25-L41). The problem is that the node references its own config through the `nodes` value, which with the latest state of this PR triggers assertions, which of course depend on the nodes config itself, therefore the infinite recursion.

A `triggerPath` will alleviate the problem since it would only trigger assertions at accessing of e.g. `system.build.toplevel`
