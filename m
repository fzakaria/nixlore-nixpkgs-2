From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdlib: 1.6.0 -> 1.6.9
Date: Wed, 28 Oct 2020 16:25:42 +0000
Message-ID: <101948.c718050381@nixpkgs.nixlore.dev>
In-Reply-To: <101948@nixpkgs.nixlore.dev>
References: <101948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101948#issuecomment-718050381
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble testing this. I'm trying to allow the `telega` client to be run on NixOS. I run  `tdlib = fetchWithConfig "https://github.com/NixOS/nixpkgs/archive/pull/101948/head.tar.gz"` and then I install `pkgs.tdlib.emacsPackagesNg.telega` to hopefully pull in the updated dependency. This gives me the following stack trace:
```
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-mus-20.09.1469.13d0c311e3a' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/system/activation/top-level.nix:95:5:
while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/system/activation/activation-script.nix:68:9:
while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/strings-with-deps.nix:70:35, called from /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/system/activation/activation-script.nix:89:18:
while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/attrsets.nix:276:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/modules.nix:98:72, called from /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/attrsets.nix:279:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/modules.nix:465:9:
while evaluating the option `environment.etc.crontab.source':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/modules.nix:497:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/modules.nix:499:17, called from /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/modules.nix:499:12:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/types.nix:256:15, called from /nix/var/nix/profiles/per-user/root/channels/nixpkgs/lib/modules.nix:499:22:
while evaluating the attribute 'allFiles' of the derivation 'crontabs' at /nix/store/3pxdiif5f4qams8ss18sq7i7728j03y1-nixpkgs-20.09.1469.13d0c311e3a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'text' of the derivation 'system-crontab' at /nix/store/3pxdiif5f4qams8ss18sq7i7728j03y1-nixpkgs-20.09.1469.13d0c311e3a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /nix/store/3pxdiif5f4qams8ss18sq7i7728j03y1-nixpkgs-20.09.1469.13d0c311e3a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'deps' of the derivation 'emacs-gcc-with-packages-20201026.0' at /nix/store/3pxdiif5f4qams8ss18sq7i7728j03y1-nixpkgs-20.09.1469.13d0c311e3a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'explicitRequires' of the derivation 'emacs-packages-deps' at /nix/store/3pxdiif5f4qams8ss18sq7i7728j03y1-nixpkgs-20.09.1469.13d0c311e3a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildInputs' of the derivation 'emacs-telega-20200814.1652' at /nix/store/gwcmrldyqjb1pcj2w2msi61xwmy3mh3p-source/pkgs/build-support/emacs/generic.nix:30:3:
cannot coerce a set to a string, at /nix/store/gwcmrldyqjb1pcj2w2msi61xwmy3mh3p-source/pkgs/build-support/emacs/generic.nix:30:3
```
