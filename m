From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sat, 28 Jan 2023 13:56:19 +0000
Message-ID: <108984.c1407404204@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1407404204
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten pretty far with Tart. Thanks to @fkorotkov for making me aware of it in the above comment!

1. Create a new, empty `Virtualization.Framework` VM named `nixos` with `tart create nixos --linux`
2. Build an `aarch64-linux` NixOS configuration as a `raw-efi` image using https://github.com/nix-community/nixos-generators. For bonus points, set `virtualisation.rosetta.enable = true` and `nix.settings.extra-platforms = [ "x86_64-linux" ]` in the VM's config, so that the VM will be able to run `x86_64` Linux binaries, as well.
3. Overwrite the Tart VM's `disk.img` with the `nixos.img` file from step 2.
4. Run the VM with `tart run nixos --rosetta rosetta`

I've spent most of my time on this so far just learning how `Virtualization.Framework` works, and not much time experimenting with the running VM, but everything I've tried so far works great, including building and running `x86_64-linux` derivations. Additionally, I think it would be straightforward to automate steps 1-3 in a Nix derivation.

Even better would be to use the Mac's `/nix/store` in the VM. To experiment with this, I did the following:

1. Run the VM with `tart run nixos --rosetta rosetta --dir="store:/nix/store"`
2. In the running VM, run `mount -t virtiofs com.apple.virtio-fs.automount /mnt`. This mounts the Mac's `/nix/store` on `/mnt/store` in the running VM. I can see all the files there, though performance is a bit slow. Maybe mounting it with some `cache=` options would help.
3. Bind mount the `virtiofs`-mounted Mac Nix store to the VM's `/nix/store` via `mount --bind /mnt/store /nix/store`. (I think this extra step is necessary due to the way that `Virtualization.Framework` makes all shared filesystems available under a single mount point, but I might be missing something.) Confirm that everything still works.

So far, so good. However, my particular use case for this VM is to use it as an `aarch64-linux` remote builder, so I want to be able to build derivations in it, while re-using the Mac's own `/nix/store` for disk and network savings. Now I try to build something that's not in the store: `nix run nixpkgs#hello`. This fails with `error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer`

Looking at the logs, the problem is apparent: `unexpected Nix daemon error: error: changing ownership of path '/nix/store': Operation not permitted`

This makes sense: Nix is running in multi-user mode on my Mac, so my Mac's `/nix/store` is owned by root and managed by the local `nix-daemon` running as root. I'm running `tart` as my local macOS user, not root, so `tart` doesn't have permissions to change ownership on the Mac's `/nix/store`.

Anyway, besides that small catch, this route looks very promising. I think the main issue for our use case is that `Virtualization.Framework` doesn't support nested virtualization, so we won't be able to use this virtualized remote `aarch64-linux` builder to run NixOS tests.
