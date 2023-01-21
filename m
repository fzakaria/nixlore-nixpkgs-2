From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deprecate docbook options
Date: Sat, 21 Jan 2023 22:19:16 +0000
Message-ID: <210917.c1399343643@nixpkgs.nixlore.dev>
In-Reply-To: <210917@nixpkgs.nixlore.dev>
References: <210917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210917#issuecomment-1399343643
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to trigger the warning, but it didn't catch my option.
```
nix-repl> sys = (nixos ({ lib, ... }: { options.extra-opt = lib.mkOption { description = "<para>the extra option</para>"; }; config = { fileSystems."/".device = "x"; boot.loader.grub.enable = false; }; }))

nix-repl> :b sys._module.args.pkgs.writeScript "check" sys.config.system.activationScripts.check-manual-docbook
  out -> /nix/store/wy3vg2wlq2mk7s96p00vfhvd8rvivfrn-check
```
```
$ cat /nix/store/wy3vg2wlq2mk7s96p00vfhvd8rvivfrn-check
if [[ $(cat /nix/store/zvzbmg408jbb7x60kdwndfv68x7mlcnj-options-used-docbook) = 1 ]]; then
  echo -e "\e[31mwarning\e[0m: This configuration contains option documentation in docbook." \
          "Support for docbook is deprecated and will be removed after NixOS 23.05." \
          "See nix-store --read-log /nix/store/6vknjm2hbvqpwql7qp1dxhg4hbq5hs26-options.json.drv"
fi

$ cat /nix/store/zvzbmg408jbb7x60kdwndfv68x7mlcnj-options-used-docbook
0
```
