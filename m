From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to upgrade due to Pillow-7.1.2 not supported for interpreter python 2.7
Date: Mon, 08 Jun 2020 11:24:50 +0000
Message-ID: <89796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89796
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm getting this now every time I try to run a nixos-rebuild.

```
lc@icecrown ~ [1]> sudo nixos-rebuild switch --show-trace
unpacking channels...
building Nix...
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-icecrown-20.09pre228622.029a5de0839' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:95:5:
while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:68:9:
while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:70:35, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:89:18:
while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:383:9:
while evaluating the option `environment.etc.dbus-1.source':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:415:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:12:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:251:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:22:
while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:263:14, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:428:27:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:12:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:251:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:417:22:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'out.outPath' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:156:13:
while evaluating the attribute 'buildInputs' of the derivation 'nixops-1.7' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:107:3:
while evaluating the attribute 'out.outPath' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:156:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-datadog-0.36.0' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:107:3:
while evaluating 'getOutput' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/stdenv/generic/make-derivation.nix:157:17, called from undefined position:
while evaluating 'callPackageWith' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:117:35, called from /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/top-level/python-packages.nix:5089:12:
while evaluating 'makeOverridable' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:67:24, called from /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/python-modules/pillow/default.nix:1:1, called from /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:69:16:
while evaluating 'makeOverridablePythonPackage' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/top-level/python-packages.nix:31:37, called from /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/python-modules/pillow/default.nix:9:1:
while evaluating 'makeOverridable' at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:67:24, called from /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/top-level/python-packages.nix:33:12:
while evaluating anonymous function at /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:30:1, called from /nix/store/psgawf6lk8i7s9n4jxsbbr8scv0bmh4a-nixos-20.09pre228622.029a5de0839/nixos/lib/customisation.nix:69:16:
Pillow-7.1.2 not supported for interpreter python2.7
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89796
