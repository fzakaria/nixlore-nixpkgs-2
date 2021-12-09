From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsa-udev-rules: unstable-2020-12-16 -> 2.1.3
Date: Thu, 09 Dec 2021 20:03:10 +0000
Message-ID: <146605.r828140474@nixpkgs.nixlore.dev>
In-Reply-To: <146605@nixpkgs.nixlore.dev>
References: <146605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146605#pullrequestreview-828140474
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```nix
{ config , pkgs }:

{

  # Disable modules:
  disabledModules = [
    "hardware/keyboard/zsa.nix"
  ];

  # Import modules from PR commit:
  imports =
    let
      pkgsReview = builtins.fetchTarball {
        url = "https://github.com/FlorianFranzen/nixpkgs/archive/328cea4b5d646675f99aaa0a749b42c70483a5c9.
tar.gz";
      };
    in
    [
      (import "${pkgsReview}/nixos/modules/hardware/keyboard/zsa.nix")
    ];

  # NixOS/nixpkgs#146605
  hardware.keyboard.zsa.enable = true;
  environment.systemPackages = with pkgs; [ wally-cli ];

}
```
```shell
$ wally-cli $FIRMWAREFILE
`Your keyboard was successfully flashed and rebooted. Enjoy the new firmware!`
```


Thanks, LGTM.

Reviewed-by: 0x4A6F <0x4A6F@users.noreply.github.com>
