From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Wed, 10 Aug 2022 07:42:38 +0000
Message-ID: <185824.c1210287028@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1210287028
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently failing, will this update fix it aswell?



> The `iosevka-comfy` build hangs (which was mentioned in [#185597 (comment)](https://github.com/NixOS/nixpkgs/issues/185597#issuecomment-1207718125)), let me see if it persists across all systems.
> 
> @ofborg build iosevka-comfy.comfy

It is not only iosevka-comfy that fails, the default variant fails as well on master:
```
~/code/github.com/NixOS/nixpkgs master
❯ nix build '.#iosevka'
error: builder for '/nix/store/p0l5xkfh3fj32kckxsgfbf3xflap5dng-iosevka-15.5.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/8k7893693wqpnfi8s0c9bv8mh2kjicxz-iosevka-15.5.2.tar.gz
       > source root is Iosevka-15.5.2
       > setting SOURCE_DATE_EPOCH to timestamp 1656159437 of file Iosevka-15.5.2/verdafile.js
       > patching sources
       > configuring
       > building
       For full logs, run 'nix log /nix/store/p0l5xkfh3fj32kckxsgfbf3xflap5dng-iosevka-15.5.2.drv'.

~/code/github.com/NixOS/nixpkgs master 1m 55s
❯ nix log /nix/store/p0l5xkfh3fj32kckxsgfbf3xflap5dng-iosevka-15.5.2.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8k7893693wqpnfi8s0c9bv8mh2kjicxz-iosevka-15.5.2.tar.gz
source root is Iosevka-15.5.2
setting SOURCE_DATE_EPOCH to timestamp 1656159437 of file Iosevka-15.5.2/verdafile.js
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
```


EDIT: seems like the update should fix this: https://github.com/be5invis/Iosevka/issues/1383#issuecomment-1186611609
