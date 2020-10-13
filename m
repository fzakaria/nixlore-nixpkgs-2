From: "monoidal" <monoidal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 logout button doesn't show
Date: Tue, 13 Oct 2020 18:06:51 +0000
Message-ID: <100108.c707916371@nixpkgs.nixlore.dev>
In-Reply-To: <100108@nixpkgs.nixlore.dev>
References: <100108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100108#issuecomment-707916371
X-GitHub-Login: monoidal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get infinite recursion on commit d74573d8 on nixos-20.03 branch with `nixos-rebuild switch`:

```
while evaluating the attribute 'system.activationScripts.script' at /home/g/nixpkgs/nixos/modules/system/activation/activation-script.nix:68:9:
while evaluating 'textClosureMap' at /home/g/nixpkgs/lib/strings-with-deps.nix:70:35, called from /home/g/nixpkgs/nixos/modules/system/activation/activation-script.nix:89:18:
while evaluating 'id' at /home/g/nixpkgs/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /home/g/nixpkgs/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /home/g/nixpkgs/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at /home/g/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /home/g/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating anonymous function at /home/g/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/g/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `environment.etc.dbus-1.source':
while evaluating the attribute 'mergedValue' at /home/g/nixpkgs/lib/modules.nix:411:5:
while evaluating anonymous function at /home/g/nixpkgs/lib/modules.nix:413:22, called from /home/g/nixpkgs/lib/modules.nix:413:9:
while evaluating 'check' at /home/g/nixpkgs/lib/types.nix:251:15, called from /home/g/nixpkgs/lib/modules.nix:414:14:
while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1' at /home/g/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating anonymous function at /home/g/nixpkgs/lib/types.nix:263:14, called from undefined position:
while evaluating the attribute 'value' at /home/g/nixpkgs/lib/modules.nix:425:27:
while evaluating anonymous function at /home/g/nixpkgs/lib/modules.nix:413:22, called from /home/g/nixpkgs/lib/modules.nix:413:9:
while evaluating 'check' at /home/g/nixpkgs/lib/types.nix:251:15, called from /home/g/nixpkgs/lib/modules.nix:414:14:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /home/g/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'desktops' at /home/g/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating 'concatMapStrings' at /home/g/nixpkgs/lib/strings.nix:31:25, called from /home/g/nixpkgs/nixos/modules/services/x11/display-managers/default.nix:124:9:
while evaluating anonymous function at /home/g/nixpkgs/nixos/modules/services/x11/display-managers/default.nix:124:27, called from undefined position:
while evaluating the attribute 'text' of the derivation 'mate-xsession' at /home/g/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'text' of the derivation 'xsession' at /home/g/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'start' at /home/g/nixpkgs/nixos/modules/services/x11/desktop-managers/default.nix:73:11:
while evaluating the attribute 'start' at /home/g/nixpkgs/nixos/modules/services/x11/desktop-managers/mate.nix:50:7:
infinite recursion encountered, at undefined position
```

The error disappears if I remove `services.xserver.desktopManager.mate.enable = true;` or use the previous commit.
