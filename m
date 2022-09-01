From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-plugins-bad cannot use nvcodec by default
Date: Thu, 01 Sep 2022 03:15:27 +0000
Message-ID: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

gst-plugins-bad cannot use nvcodec by default. This can be verified in one of two ways:
- use `gst-inspect-1.0 nvcodec`. make sure you delete `~/.cache/gstreamer-1.0/registry.x86_64.bin` each time before running `gst-inspect-1.0`
  1. `nix shell nixpkgs#gst_all_1.gstreamer`
  2. set `GST_PLUGIN_SYSTEM_PATH_1_0` to `$(nix eval --raw nixpkgs#gst_all_1.gst-plugins-bad)/lib`
  3. `GST_DEBUG=2 gst-inspect-1.0 nvcodec`
  4. it says `nvcodec gstcudaloader.c:139:gst_cuda_load_library: Could not open library libcuda.so.1` and `0 features`. Here is the full output: [error.txt](https://github.com/NixOS/nixpkgs/files/9466479/error.txt)
- open `clapper`, a gstreamer based video player, and find that `nvcodec` is not in `Preference -> Tweaks -> Plugin Ranking`.

However, if I set `LD_LIBRARY_PATH` to `/run/opengl-driver/lib:$(nix eval --raw nixpkgs#cudatoolkit)/lib`:
- `GST_DEBUG=2 gst-inspect-1.0 nvcodec` says `18 features`. Full output is here:  [ok.txt](https://github.com/NixOS/nixpkgs/files/9466512/ok.txt)
- `clapper` can uses `nvcodec` to play videos

### Additional context
I have tried to `addOpenGLRunpath` all libs of `gst_all_1.gst-plugins-bad`, but there is no difference and `LD_LIBRARY_PATH` is still needed.

### Notify maintainers
@jtojnar @jonringer who contribute to gst-plugins-bad
@samuela who is one of cuda maintainers
@tomfitzhenry who is clapper's maintainer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.61, NixOS, 22.11 (Raccoon), 22.11.20220829.3c51431`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/store/bpcyza9419m4zhxdqljf3giadw2ibgv4-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189217
