From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Fri, 17 Mar 2023 19:34:32 +0000
Message-ID: <221540.c1474314506@nixpkgs.nixlore.dev>
In-Reply-To: <221540@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540#issuecomment-1474314506
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this basically @Mic92's `nix-eval-jobs`?

I don't think so.  `nix-eval-jobs` doesn't seem to know how to turn a Hydra job's `.constituents` into a pile of separate derivations, which is what this script does.  Instead it just gives you a single derivation which doesn't actually build the constituents:
```
nix-shell -p nix-eval-jobs --command 'nix-eval-jobs --expr "(import <nixpkgs/nixos/release-combined.nix> { supportedSystems = [\"x86_64-linux\"]; }).tested"'
warning: `--gc-roots-dir' not specified
{"attr":"","attrPath":[],"drvPath":"/nix/store/iraxp77m9qgkq8xd4dyabj36n6i94vis-nixos-23.05pre56789.gfedcba.drv","name":"nixos-23.05pre56789.gfedcba","outputs":{"out":"/nix/store/5zgj84nhm8yciyx2mimf9vw5lb6d1m78-nixos-23.05pre56789.gfedcba"},"system":"x86_64-linux"}
```
If you run `nix show-derivation` on the derivation above you'll see that it has `constituents` as an environment variable.  That derivation won't build the constituents; all it does is write their names into a file.
