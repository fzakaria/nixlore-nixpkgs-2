From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Wed, 26 Jul 2023 22:07:19 +0000
Message-ID: <245250.c1652566295@nixpkgs.nixlore.dev>
In-Reply-To: <245250@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#issuecomment-1652566295
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> takes a bootspec as input and outputs repart definitions as output instead of having a DSL at the nix expression Level for setting partition contents.

The bootspec does not contain all the information necessary to build an image. Additionally, if we statically assemble an image, and not rely on the generation mechanism, bootspec doesn't really benefit us. We can just use the normal templating mechanisms Nix provides. The issue bootspec really addresses (at least to me) is that it has all the information in place for a bootloader installer that cannot rely on normal templating in Nix. 

> makes the builder usable outside of NixOS

Outside NixOS, you should probably just use systemd-repart directly or use mkosi wich also uses systemd-repart under the hood.

> To get a working NixOS (non appliance) image if nix binary is in the target image

I want to address this outside of this PR. This PR really just adds the NixOS primitives to create an image with systemd-repart. I believe this is also a more elegant approach. `make-disk-image.nix` for example suffers from a lot of complexity because it tries to do everything at once without many abstractions in between. 

The way I envision to eventually create a fully working Nix image (that also supports generations and can be used by qemu-vm.nix) is by creating all the necessary pieces in separate derivations (or at least outside the image builder itself) and just copy the resulting files to the right spots inside the image via the primitives exposed in `image.repart`. So we would for example have an ESP builder that can assemble the directory tree for an entire ESP (with generations) and then just tell system-repart to copy this tree into the ESP.  Registration of the closure is then done via a systemd service in userspace.
