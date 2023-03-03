From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Fri, 03 Mar 2023 10:43:17 +0000
Message-ID: <179701.c1453325730@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1453325730
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so, I don't think `--system aarch64-linux` will help you here. That's just for the new CLI: https://nixos.org/manual/nix/stable/command-ref/new-cli/nix.html?highlight=--system#options. The equivalent for `nix-build` I think is `--argstr system aarch64-linux`. I think you're not actually building on the remote as a result of this.

Also, I noticed that `'ssh-ng://builder@localhost?ssh-key=/etc/nix/builder_ed25519'` doesn't include the system of the linux VM. I think it should be `'ssh-ng://builder@localhost?ssh-key=/etc/nix/builder_ed25519 aarch64-linux'`.

NB there shouldn't be any cross compilation (from Nix's perspective here) as our virtualization `buildPlatform` (nomenclature from https://nixos.org/manual/nixpkgs/stable/#chap-cross) matches our `hostPlatform` of `aarch64-linux`.

If the above doesn't work out I'd encourage you to try the flake option above (the new CLI has a better UX imo).

I'm also happy to build this image for you and share the binary which might be a lot easier!
