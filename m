From: "adomixaszvers" <adomixaszvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option does not support flakes
Date: Sat, 19 Feb 2022 08:14:46 +0000
Message-ID: <97855.c1045965081@nixpkgs.nixlore.dev>
In-Reply-To: <97855@nixpkgs.nixlore.dev>
References: <97855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97855#issuecomment-1045965081
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-option` uses two expressions `configExpr` and `optionsExpr` https://github.com/NixOS/nixpkgs/blob/77d8adb8b98a160603a5457159d04935a15c82f4/pkgs/tools/nix/nixos-option/nixos-option.cc#L588-L589 which can be overridden by `--config_expr` and `--options_expr` https://github.com/NixOS/nixpkgs/blob/77d8adb8b98a160603a5457159d04935a15c82f4/pkgs/tools/nix/nixos-option/nixos-option.cc#L606-L609.

My flake is compatible with nix_2_3 via flake-compat https://github.com/adomixaszvers/dotfiles-nix/blob/b092ec237ff64fa975d90b43cc5345c3de239426/flakeCompat.nix and https://github.com/adomixaszvers/dotfiles-nix/blob/b092ec237ff64fa975d90b43cc5345c3de239426/default.nix so I could use `nixos-option` like this:
```
❯ export CONFIG_PREFIX='let flake = import ~/.config/nixpkgs; in flake.nixosConfigurations.raspberrypi-nixos'

~
❯ nixos-option --config_expr "${CONFIG_PREFIX}.config" --options_expr "${CONFIG_PREFIX}.options" nix.nixPath 
Value:
[
  "nixpkgs=/nix/store/hkl03hpzvq0pj2qkc56485dd8fm27nng-source"
  "nixos-hardware=/nix/store/xmdajfhdaxc38kjymr7rdfdya6yv9r0s-source"
  "sops-nix=/nix/store/kmsf5s8pqha16cxmhqlsg81ld7chwzm3-source"
]

Default:
[
  "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
  "nixos-config=/etc/nixos/configuration.nix"
  "/nix/var/nix/profiles/per-user/root/channels"
]

Type:
"list of strings"

Description:
''
  The default Nix expression search path, used by the Nix
  evaluator to look up paths enclosed in angle brackets
  (e.g. <literal>&lt;nixpkgs&gt;</literal>).
''

Declared by:
[ "/nix/store/hkl03hpzvq0pj2qkc56485dd8fm27nng-source/nixos/modules/services/misc/nix-daemon.nix" ]

Defined by:
[ "/nix/store/xn9biv5gqcl8qhphpz72w50hn9ks8yl4-source/nixos/nix-registry.nix" ]
```
And it works with home-manager configurations too:
```
❯ export CONFIG_PREFIX='let flake = import ~/.config/nixpkgs; in flake.homeConfigurations.work' 

~
❯ nixos-option --config_expr "${CONFIG_PREFIX}.config" --options_expr "${CONFIG_PREFIX}.options" home.stateVersion
Value:
"21.11"

Default:
"18.09"

Type:
"one of \"18.09\", \"19.03\", \"19.09\", \"20.03\", \"20.09\", \"21.03\", \"21.05\", \"21.11\""

Description:
''
  It is occasionally necessary for Home Manager to change
  configuration defaults in a way that is incompatible with
  stateful data. This could, for example, include switching the
  default data format or location of a file.
  </para><para>
  The <emphasis>state version</emphasis> indicates which default
  settings are in effect and will therefore help avoid breaking
  program configurations. Switching to a higher state version
  typically requires performing some manual steps, such as data
  conversion or moving files.
''

Declared by:
[ "/nix/store/g1gcxnf5whqzc72g63h0jai6if9fsp6b-source/modules/misc/version.nix" ]

Defined by:
[ "<unknown-file>" ]
```
It should be possible to make it less clunky by upgrading `nixos-option` code.
