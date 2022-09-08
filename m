From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: patch for #188524
Date: Thu, 08 Sep 2022 15:37:33 +0000
Message-ID: <190304.c1240887877@nixpkgs.nixlore.dev>
In-Reply-To: <190304@nixpkgs.nixlore.dev>
References: <190304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190304#issuecomment-1240887877
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe nix-review is doing something funky, but this fails to build for me:
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-190304]$ nix log /nix/store/lc0lv86mx2lral4zqlgkb586d6hdsxva-fido2luks-0.2.20-vendor.tar.gz.drv
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking sources
> unpacking source archive /nix/store/b1jz055jsq6f3l7qy18jhl88453yn36g-source
> source root is source
> @nix { "action": "setPhase", "phase": "patchPhase" }
> patching sources
> applying patch /nix/store/1k7mh0994jrxy2yd1hj8wwncv6hp1j63-libcryptsetup-rs.patch
> patching file Cargo.lock
> patching file Cargo.toml
> @nix { "action": "setPhase", "phase": "configurePhase" }
> configuring
> no configure script, doing nothing
> @nix { "action": "setPhase", "phase": "buildPhase" }
> building
>     Updating crates.io index
> error: failed to sync
> 
> Caused by:
>   failed to load pkg lockfile
> 
> Caused by:
>   Unable to update registry `crates-io`
> 
> Caused by:
>   failed to fetch `https://github.com/rust-lang/crates.io-index`
> 
> Caused by:
>   the global directory doesn't exist: No such file or directory; class=Os (2); code=NotFound (-3)
> Traceback (most recent call last):
>   File "/nix/store/nr39ky7gy806a7qclikfnpb9gai8k4qr-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
>     main()
>   File "/nix/store/nr39ky7gy806a7qclikfnpb9gai8k4qr-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
>     assert list(data.keys()) == ["source"]
> AssertionError
> ```
It might be something with nix-review. Linux builds seem to have succeeded in ofborg, and I've pulled this change to my nixos configuration and managed to unlock the boot partition with it.
