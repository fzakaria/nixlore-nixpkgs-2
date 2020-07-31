From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Fri, 31 Jul 2020 18:43:52 +0000
Message-ID: <91295.c667295078@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-667295078
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You basically need to use this pull request for your `system/boot/loader/raspberrypi/raspberrypi.nix`. So maybe add a module like this to your NixOS configuration.
```nix
let nixpkgs_rpi_loader = builtins.fetchTarball {
  url = "https://github.com/jbaum98/nixpkgs/archive/68d9a30b4ddb52cbcb98eae11a14fd7d0dd945f2.tar.gz";
  sha256 = "1vglz99gaffsprzkpnhpafxhd5ckwxhn3sfz87lqp3h6q0h6xblw";
};
in {
  disabledModules = [ "system/boot/loader/raspberrypi/raspberrypi.nix" ];
  imports = [ "${nixpkgs_rpi_loader}/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix" ];
}
```
That's not exactly [what I have](https://git.sr.ht/~jakewaksbaum/pi/tree/275bd4414fc6f2c579df6ab3b3a7887ce75f70a1/flake.nix#L20-23) because I'm using flakes, but I think it should work.

Then, if you want, you can set `boot.loader.raspberryPi.configurationLimit` to something lower than it's default value, 20. It should then, when you run `nixos-rebuild switch` or `/run/current-system/bin/switch-to-configuration activate`, delete the oldest configurations from the `boot` partition until you have that number.
