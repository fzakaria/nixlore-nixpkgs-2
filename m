From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sat, 18 Jun 2022 15:22:34 +0000
Message-ID: <108984.c1159482924@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1159482924
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless it has already been built and cached somewhere...

That would be `hydra.nixos.org`. If we add a system configuration to the relevant channels, as channel blockers, we can pretty much guarantee an "image" to be available.
Scare quotes because we could use 9p for the system store, just like we do in the tests. The work of configuring the VM is best done through a `nix-darwin` module. Or perhaps two modules. One for bootstrapping a lightweight builder, and a second one for configuring a VM with arbitrary configuration, that can also serve as a linux builder.
