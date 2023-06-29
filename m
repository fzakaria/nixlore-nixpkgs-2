From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: init at 12.2.0
Date: Thu, 29 Jun 2023 13:30:55 +0000
Message-ID: <240457.c1613188589@nixpkgs.nixlore.dev>
In-Reply-To: <240457@nixpkgs.nixlore.dev>
References: <240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240457#issuecomment-1613188589
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! The manifests list sets of arguments to invoke  [`build-cuda-redist-package.nix`](https://github.com/NixOS/nixpkgs/blob/2d355cacaeb36af1258554496fec354f225c15a7/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix) with, and you've already found the `extension.nix` where all the things get wired together


#### Check-list

- [x] Verified the json:

```
❯ wget https://developer.download.nvidia.com/compute/cuda/redist/redistrib_12.2.0.json -O pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.2.0.json
❯ git diff
pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.2.0.json
│1151│}   │1151│}
\ No newline at end of file
```

An extra `\n`?

- [ ] Verifying the new package set:

```
❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:Dessix/nixpkgs/dev/dessix/update-cudatoolkit-12.2#cudaPackages_12_2.cuda_nvcc
error: hash mismatch in fixed-output derivation '/nix/store/yjk6l9qaaxnhi0ii7sims8bc7xa733nn-cuda_nvcc-linux-x86_64-12.2.91-archive.tar.xz.drv':
         specified: sha256-yJnFjQfbvjN6vq0BM3oq7HKn/UYAuVg4sEQzXIUZnGs=
            got:    sha256-1wOvCb6jmZtAyMBAlaeOx2zPArEQlAWTAKOpwr1S7GE=
error: 1 dependencies of derivation '/nix/store/mydj6kvjwj71i6snhyfsnnrrkw80qvh6-cuda_nvcc-12.2.91.drv' failed to build
```

Now that's odd.
CC @kmittman we get a hash mismatch between the manifest and the actual tars
