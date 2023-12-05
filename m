From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: fixed installing of languages
Date: Tue, 05 Dec 2023 22:16:24 +0000
Message-ID: <241542.c1841710304@nixpkgs.nixlore.dev>
In-Reply-To: <241542@nixpkgs.nixlore.dev>
References: <241542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241542#issuecomment-1841710304
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this PR is breaking my wordpress setup. Since the `languages` folder does not exist in the vanilla wordpress package, the `cp` instruction is failing !

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/zwfrf3digisnz0q2r1h5c2mmj6f21gdd-wordpress-6.3.2
source root is wordpress-6.3.2
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
cp: target '/nix/store/bw9k7ksk0x70j183k7b3qbph4wrcsqx1-wordpress-lavoixduntexte.normalesup.eu-6.3.2/share/wordpress/wp-content/languages/': No such file or directory
```
