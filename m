From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] deno: 1.6.3 -> 1.8.0 -> 1.8.1
Date: Wed, 20 Jan 2021 12:56:21 +0000
Message-ID: <110156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110156
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump deno to ~`1.7.0`~ ~`1.8.0`~ `1.8.1`

Note, if you like the cat compile test from previous PRs you now need to compile with `--allow-read`

`./result/bin/deno compile --allow-read --unstable https://deno.land/std@0.84.0/examples/cat.ts`

* **New:** Make it easier to override `librusty_v8` so that people can revert or update easier with overrides
* ~Dropped aarch64-linux as it's not released in rusty_v8 0.16.0~ aarch64-linux is back in 0.20.0
  * The arch build of rusty_v8 is failing to build aarch64-linux
    * PR tracking adding aarch64-linux back into CI: https://github.com/denoland/rusty_v8/pull/589
* Added `aarch64-darwin` as it's been manually complied and added to releases since `0.14.0`
* Removed `fetchSubmodules` as it couldn't fetch wpt at detached commit `a51d36327febebc8634d7b523a7e620f4ebdbf26`. Doesn't seem required for much
other than testing which we're not running right now.
* Added

---

Things still to resolve:

~`aarch64-linux` missing: I'm not sure what the process is here when dropping an architecture, especially when it should be added back in the next couple of versions. I'm happy to leave this PR in draft until it's fixed.~ Resolved

Would be nice if someone with an `aarch64-darwin` machine could give this a go although I'd imagine they're fairly rare among nix users currently and that becomes rarer when you talk about `aarch64-darwin` + nix + deno users.

New binary `denort` is used for the new `--slim` compile option but it can't really use a local `denort` binary.
```
result
├── bin
│   ├── deno
│   └── denort
└── share
    ├── bash-completion
    │   └── completions
    │       └── deno.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── deno.fish
    └── zsh
        └── site-functions
            └── _deno
```
It'll look for a zip matching the target env within the cache (e.g. `~/.cache/deno/dl/release/v1.7.0/denort-x86_64-unknown-linux-gnu.zip`) and if it doesn't exist it'll download from https://dl.deno.land

Faffing around trying to make a custom zip so it uses a nix compatible `denort` will either be impossible or a nightmare. I might look at adding a flag to deno so you can force a specific pre-existing `denort` binary.
Until then I will probably delete it from the result.

The `--slim` feature does work though and the result can be ran in a normal distro
```
λ ./result/bin/deno compile --allow-read --lite --unstable https://deno.land/std@0.79.0/examples/cat.ts
Check https://deno.land/std@0.79.0/examples/cat.ts
Bundle https://deno.land/std@0.79.0/examples/cat.ts
Compile https://deno.land/std@0.79.0/examples/cat.ts
Checking https://dl.deno.land/release/v1.7.0/denort-x86_64-unknown-linux-gnu.zip
Download has been found
Archive:  /tmp/.tmpinJrgq/denort..zip
  inflating: denort
Emit cat
λ mv cat cat-slim
λ ./result/bin/deno compile --allow-read --unstable https://deno.land/std@0.79.0/examples/cat.ts
Check https://deno.land/std@0.79.0/examples/cat.ts
Bundle https://deno.land/std@0.79.0/examples/cat.ts
Compile https://deno.land/std@0.79.0/examples/cat.ts
Emit cat
λ ls -al cat*
.rwxrwxrwx jk users 44 MB Wed Jan 20 11:48:26 2021  cat
.rwxrwxrwx jk users 33 MB Wed Jan 20 11:47:46 2021  cat-slim
λ ls /tmp/.tmpinJrgq/denort..zip
 /tmp/.tmpinJrgq/denort..zip
λ ls /tmp/.tmpinJrgq
 denort   denort..zip
λ ./cat-slim README.md
zsh: no such file or directory: ./cat-slim
λ docker run -v $PWD:/dir -it debian:buster-slim
$ cd dir
$ ./cat-slim README.md
<p align="center">
# ...
```
I haven't bothered with the new --target option as I've seen some compilation issues in the deno GH issues & when working it'll have a pretty similar result to `--lite`

New note:

this is the ldd of the `--slim` build:
```
./result/bin/deno compile --allow-read --lite --unstable https://deno.land/std@0.79.0/examples/cat.ts
Check https://deno.land/std@0.79.0/examples/cat.ts
Bundle https://deno.land/std@0.79.0/examples/cat.ts
Compile https://deno.land/std@0.79.0/examples/cat.ts
Archive:  /tmp/.tmpFvreLw/denort..zip
  inflating: denort
Emit cat
λ ldd cat
	linux-vdso.so.1 (0x00007ffc27bf6000)
	libdl.so.2 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libdl.so.2 (0x00007f0c3bf44000)
	libstdc++.so.6 => not found
	libgcc_s.so.1 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libgcc_s.so.1 (0x00007f0c3bf2a000)
	librt.so.1 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/librt.so.1 (0x00007f0c3bf1f000)
	libpthread.so.0 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libpthread.so.0 (0x00007f0c3befe000)
	libm.so.6 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libm.so.6 (0x00007f0c3bdbb000)
	libc.so.6 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6 (0x00007f0c3bbf8000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib64/ld-linux-x86-64.so.2 (0x00007f0c3e693000)
```
so there might be a way to make it work :shrug:

---

~new webGPU API is having some issues~ seems to be working more consistently now

`./result/bin/deno run --unstable --allow-write=output.png https://raw.githubusercontent.com/crowlKats/webgpu-examples/f3b979f57fd471b11a28c5b0c91d0447221ba77b/hello-triangle/mod.ts`
```
error: TS2304 [ERROR]: Cannot find name 'GPUTexture'.
  texture: GPUTexture;
...
```
But using the prebuilt 1.8.0 release on my arch linux machine I'm getting `no suitable adapter found`

Update - using `1.8.1`:

seems to behave like other machines
```bash
$ ./result/bin/deno run --unstable --allow-write=output.png https://raw.githubusercontent.com/crowlKats/webgpu-examples/main/hello-triangle/mod.ts
Download https://raw.githubusercontent.com/crowlKats/webgpu-examples/main/hello-triangle/mod.ts
Download https://raw.githubusercontent.com/crowlKats/webgpu-examples/main/utils.ts
Download https://raw.githubusercontent.com/crowlKats/webgpu-examples/main/deps.ts
Check https://raw.githubusercontent.com/crowlKats/webgpu-examples/main/hello-triangle/mod.ts
no suitable adapter found
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110156
base-commit: 9fe8be66858a7d62a866b246f89c372bd4227e2f
