From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild offline
Date: Wed, 18 Dec 2024 23:33:00 +0000
Message-ID: <151548.c2552463043@nixpkgs.nixlore.dev>
In-Reply-To: <151548@nixpkgs.nixlore.dev>
References: <151548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151548#issuecomment-2552463043
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not exactly sure when, but both of your suggested behaviors seem to have been implemented. can this be closed?

```
✖ >>  sudo nixos-rebuild switch --flake .#uMsiLaptop --offline
error:
       … while calling the 'seq' builtin
         at /nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/lib/modules.nix:334:18:
          333|         options = checked options;
          334|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          335|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/lib/modules.nix:273:9:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |         ^
          274|           let

       … while evaluating the module argument `pkgs' in "/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/nixos/modules/services/hardware/bluetooth.nix":

       … while evaluating the option `nixpkgs.overlays':

       … while evaluating definitions from `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/flake.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Failed to open archive (Source threw exception: error: unable to download 'https://github.com/NixOS/nixpkgs/archive/58a1abdbae3217ca6b702f03d3b35125d88a2994.tar.gz': Could not resolve hostname (6))
```

It should say "Impossible without internet" or somthing to that effect, or do a best effort switch (because when your networking is broken, you're effed).
