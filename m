From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `nixpkgs.config.pulseaudio`; build packages with Pulse support by default
Date: Fri, 21 Oct 2022 17:36:59 +0000
Message-ID: <139344.c1287255322@nixpkgs.nixlore.dev>
In-Reply-To: <139344@nixpkgs.nixlore.dev>
References: <139344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139344#issuecomment-1287255322
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way we could just make `nixpkgs.config.pulseaudio` default to true if `isLinux` and nuke the adhoc logic from all of the consumers of it?

~~yes by adding it to https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/config.nix and removing `or ...` from the uses of it (assuming stdenv.isLinux can be used in config.nix)~~
EDIT: its not possible due to infinite recursion

i would prefer removing the option completely and building with pulseaudio by default due to the reasons listed in the OP
