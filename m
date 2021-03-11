From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnnPackages: Remove statically linked .a files.
Date: Thu, 11 Mar 2021 02:36:46 +0000
Message-ID: <115768.c796388639@nixpkgs.nixlore.dev>
In-Reply-To: <115768@nixpkgs.nixlore.dev>
References: <115768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115768#issuecomment-796388639
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without setting `removeStatic` to true, the size of `cudnn_cudatoolkit_11_2` is about 3G

```console
$ nix-build -A cudnn_cudatoolkit_11_2
/nix/store/chncvxzv80p006i1ajz4mpq9xjkv9pmm-cudatoolkit-11.2-cudnn-8.1.0
$ nix path-info -s -h /nix/store/chncvxzv80p006i1ajz4mpq9xjkv9pmm-cudatoolkit-11.2-cudnn-8.1.0
/nix/store/chncvxzv80p006i1ajz4mpq9xjkv9pmm-cudatoolkit-11.2-cudnn-8.1.0           2.9G
```

With setting `removeStatic`, it is about 1.5G:

```console
$ nix-build -E 'with import ./. {}; (cudnn_cudatoolkit_11_2.overrideDerivation (origDrv: { XXX = origDrv; })).XXX.override { removeStatic = true; }'
/nix/store/fsw48xz2r3k42lyygzi0j1ci90xi1y7l-cudatoolkit-11.2-cudnn-8.1.0
$ nix path-info -s -h /nix/store/fsw48xz2r3k42lyygzi0j1ci90xi1y7l-cudatoolkit-11.2-cudnn-8.1.0
/nix/store/fsw48xz2r3k42lyygzi0j1ci90xi1y7l-cudatoolkit-11.2-cudnn-8.1.0           1.4G
```

This is a pretty nice space saving.
