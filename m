From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add .container derivation to nixos/default.nix building ./bin/run-nixos-container
Date: Wed, 16 Sep 2020 21:24:41 +0000
Message-ID: <98133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98133
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Existing command: nixos-run-vm

Currently, when you build a a NixOS configuration, there is a convenient `.vm` attribute, pointing to a derivation which builds a directory containing a VM disk image and a helpful `./bin/run-nixos-vm` script which boots that VM image with QEMU.

This is convenient for many reasons:
- It works immediately with no user setup or configuration
- It doesn't require root
- It doesn't leave any state around
- It works perfectly on non-NixOS systems
- A number of useful quality-of-life features are set up by default, like filesystem sharing
- Arbitrary additional options can be passed to nixos-run-vm which are then passed to QEMU, which makes this extensible.

It works very well for a variety of use cases. The most common use is to test new NixOS configurations; it's recommended for that purpose in the NixOS manual, and `.vm` is automatically built by `nixos-rebuild build-vm`.

Personally I use it for kernel development. It also is useful on the Nix-on-Debian deployment that I manage, where it's sometimes useful to spin up a real NixOS machine temporarily to try something out. It's also been fairly useful as an impressive way to demonstrate the capabilities of Nixpkgs/NixOS and the rich features available.

## New command: nixos-run-container

For some use cases, a `./bin/nixos-run-container` would be better.

This would build a NixOS container image and then use some unprivileged container tool (such as [bubblewrap](https://github.com/containers/bubblewrap) or some other) to run it, in the same way `./bin/nixos-run-vm` does.

`./bin/run-nixos-container` would have all the same benefits of `./bin/run-nixos-vm`:
- Works immediately with no user setup
- No root
- No state
- Works on non-NixOS

Plus a few additional benefits:
- Substantially faster when hardware virtualization isn't available
- Likely faster to start up

And a few disadvantages:
- Shares the kernel of the host, which makes it unable to test new kernels
- Less realistic configuration testing (since a container is less like booting for real than a VM is)

This should be pretty easy to write; we can use the existing support in NixOS to build container images; really we're just providing the convenience script, `./bin/run-nixos-container`, to make it extremely easy to use.

I suggest that we should then put it in `nixos/default.nix` next to `.vm`, and also add a `build-container` subcommand to `nixos-rebuild` to use it, and document it in the manual as an alternative way to test configurations.

If people are fine with this idea, and with putting it in `nixos/default.nix`, I'll go ahead and implement this; again it should be easy since we can already build container images straightforwardly.

Alternatively, maybe something like this already exists? In which case, I suggest we should put it in `nixos/default.nix` and have it build a script with the name `./bin/run-nixos-container`, and document and encourage its use in the same way as `run-nixos-vm`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98133
