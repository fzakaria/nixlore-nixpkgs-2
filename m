From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable: options-docbook fails because of nextcloud18
Date: Sat, 13 Mar 2021 16:46:55 +0000
Message-ID: <116159.c798615931@nixpkgs.nixlore.dev>
In-Reply-To: <116159@nixpkgs.nixlore.dev>
References: <116159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116159#issuecomment-798615931
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it seems like it not so easy. My estimate of the root cause is wrong, by error I looked onto an old version of the module. Sorry for that. In the most recent version of nixpkgs-unstable (c5147860e23ed75ce9d40298c66b416c00be1167) there is no mention of nextcloud18 in the module. Still I have the same problem. The full output of `nixos-rebuild switch --show-trace` is as follows:

```
building Nix...
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-nix-rasp-21.05pre-git' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/nixos/modules/system/activation/top-level.nix:95:5:
while evaluating the attribute 'system.activationScripts.script' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/nixos/modules/system/activation/activation-script.nix:80:9:
while evaluating 'textClosureMap' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/strings-with-deps.nix:75:35, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/nixos/modules/system/activation/activation-script.nix:101:18:
while evaluating 'id' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at undefined position:
while evaluating 'g' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:139:72, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:512:9:
while evaluating the option `system.activationScripts.etc.text':
while evaluating the attribute 'mergedValue' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:544:5:
while evaluating the attribute 'values' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:538:9:
while evaluating the attribute 'values' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:637:7:
while evaluating anonymous function at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:524:28, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:524:17:
while evaluating definitions from `/nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/nixos/modules/system/etc/etc.nix':
while evaluating 'dischargeProperties' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:596:25, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:525:137:
while evaluating the attribute 'value' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:379:44:
while evaluating the attribute 'sources' of the derivation 'etc' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating 'g' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:139:72, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:512:9:
while evaluating the option `environment.etc.dbus-1.source':
while evaluating the attribute 'mergedValue' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:544:5:
while evaluating anonymous function at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:546:17, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:546:12:
while evaluating 'check' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/types.nix:345:15, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:546:22:
while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating anonymous function at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/types.nix:354:14, called from undefined position:
while evaluating the attribute 'value' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:557:27:
while evaluating anonymous function at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:546:17, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:546:12:
while evaluating 'check' at /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/types.nix:345:15, called from /nix/store/h8kvkz0al23kw1m9hwxrak522l3qdlkd-nixpkgs-unstable-src/lib/modules.nix:546:22:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manpages' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'manual-olinkdb' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manual-combined' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'generated-docbook' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'options-docbook.xml' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating 'genRelatedPackages' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/nixos/lib/make-options-doc/default.nix:51:34, called from /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/nixos/lib/make-options-doc/default.nix:39:99:
while evaluating anonymous function at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/nixos/lib/make-options-doc/default.nix:70:57, called from undefined position:
while evaluating 'describe' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/nixos/lib/make-options-doc/default.nix:56:18, called from /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/nixos/lib/make-options-doc/default.nix:70:60:
while evaluating 'attrByPath' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/lib/attrsets.nix:24:35, called from /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/nixos/lib/make-options-doc/default.nix:61:38:
while evaluating 'attrByPath' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/lib/attrsets.nix:24:35, called from /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/lib/attrsets.nix:29:12:
while evaluating the attribute 'nextcloud18' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/top-level/all-packages.nix:6600:48:
while evaluating the attribute 'nextcloud18' at /nix/store/kih8qrnq654qjkypixhrfhlg9p539k19-nixpkgs-unstable-src/pkgs/servers/nextcloud/default.nix:34:3:
Nextcloud v18 has been removed from `nixpkgs` as the support for it was dropped
by upstream in 2021-01. Please upgrade to at least Nextcloud v19 by
declaring

    services.nextcloud.package = pkgs.nextcloud19;

in your NixOS config.

[1] https://docs.nextcloud.com/server/18/admin_manual/release_schedule.html
```

If there is anything I can do to help investigate this issue further, please just tell me.
