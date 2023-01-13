From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/minecraft-server: should executable path be hardcoded?
Date: Fri, 13 Jan 2023 17:30:23 +0000
Message-ID: <210562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210562
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it stands currently, the [minecraft-server](https://github.com/NixOS/nixpkgs/blob/9b896acabe4332fee1939c33a310e17ee62e81bb/nixos/modules/services/games/minecraft-server.nix) module hard-codes the executable path to be `${cfg.package}/bin/minecraft-server`.
This makes sense in the context of the original `minecraft-server` package, however it does get a little stranger for packages that provide different server types that are also run as a Minecraft server (`papermc` and `purpur`, for example) which are forced to name the start script in `./bin/` `minecraft-server`.

My question is:
Should the `minecraft-server` module be changed to not hard-code the executable path for running the server?


This would allow packages to name their startup executable however they wish (`papermc` could have its script just named `paper`, for example).
Plus, since this would be using `getExe`, it would respect the `meta.mainProgram` of the package.

One small downside, however, would be that if you fed in a package that wasn't a Minecraft server, it would attempt to run its executable in the `minecraft-server` service, instead of erroring out because the `minecraft-server` executable wasn't found.


I've gone ahead and made a branch that does this here: https://github.com/Infinidoge/nixpkgs/commit/9fee2d13387da30ecbaf1fbc2d500adb1150d428
It passes the module test, which can be done with this command:
```
nix build github:Infinidoge/nixpkgs/nixos/minecraft-server/getExe#nixosTests.minecraft-server
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210562
