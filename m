From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm will fail if last ran `setupCommands` command exits with failure status code
Date: Mon, 06 Feb 2023 00:32:21 +0000
Message-ID: <214845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214845
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Investigated [here](https://github.com/NixOS/nixpkgs/pull/199881#issuecomment-1418295637).

### Steps To Reproduce

Add commands to `services.xserver.displayManager.setupCommands`, ensure it is the last, and that the last command return `!= 0`, e.g. run `false`.

### Expected behavior

LightDM still works **or** that failure in any of the fragments added to `services.xserver.displayManager.setupCommands` fails.

### Additional context

The fact that the ordering of the `services.xserver.displayManager.setupCommands` values affect their behaviour is the surprising fact here.

I figure the fix is to always end with e.g. `:` or `true` for [the LightDM setup script](https://github.com/NixOS/nixpkgs/blob/641167da0112e3bbcdbfa282279b7ba92d418a3a/nixos/modules/services/x11/display-managers/lightdm.nix#L62-L65), as it is the longstanding expected behaviour here

 - https://github.com/canonical/lightdm/blame/cac805d87fc6d894b06b4f078cf4e3049495f1e6/src/seat.c#L1330-L1336

### Metadata

Observed on 0591d6b57bfeb55dfeec99a671843337bc2c3323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214845
