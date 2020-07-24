From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: fix on darwin
Date: Fri, 24 Jul 2020 21:23:18 +0000
Message-ID: <93769.c663740184@nixpkgs.nixlore.dev>
In-Reply-To: <93769@nixpkgs.nixlore.dev>
References: <93769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93769#issuecomment-663740184
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli @rawkode unfortunately the conditional is still needed.  I tried compiling latest go-piv/piv-go#75 unconditionally on darwin and got:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/slyckbirmqymy0yj4cy27r21j8v2lmg8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/ggq7300zpz3js06xyfq5hkfppq8zg9xd-use-piv-go-75.patch
patching file go.mod
patching file go.sum
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./.
github.com/go-piv/piv-go/piv
# pkg-config --cflags  -- libpcsclite
Package libpcsclite was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcsclite.pc'
to the PKG_CONFIG_PATH environment variable
No package 'libpcsclite' found
pkg-config: exit status 1
```

it looks like the `pkg-config` lines are *not* harmless on distros that don't support pkg-config 😞
