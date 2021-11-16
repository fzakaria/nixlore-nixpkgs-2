From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Tue, 16 Nov 2021 13:55:31 +0000
Message-ID: <142319.c970297512@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-970297512
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for integrating this!

Not necessarily a problem, but I'm looking at the remaining instances of `node-env.nix` (excluding the common instance at `pkgs/development/node-packages/node-env.nix`).

In this PR, there are places where the `writeShellScript` has been added to a local copy of `node-env.nix` and its caller, but without the changes to `node-env.nix` that require it, for example, `zigbee2mqtt` and `isso`. And the looking through the nixpkgs, a case of a local `node-env.nix` without this change in `mjolnir`.

I hope all of the `node-env.nix` consumers in nixpkgs can use the single shared instance, but there might be some traps so I'm happy to consider that out of scope for now. However, some the changes in "treewide: pass and inherit writeShellScript in node2nix packages" that add an unused argument seem unnecessary. Is there a reason to add it here?

As a sanity check, looking at the instances of `writeShellScript` in the various `node-env.nix` files shows that only `node-packages` and `commitizen` make use of it.
```
$ find . -name node-env.nix | xargs grep -e writeShellScript
```
