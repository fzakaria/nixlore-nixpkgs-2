From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: espeak-ng unable to find libasound_module_pcm_pulse.so on non-NixOS systems
Date: Thu, 23 Mar 2023 13:05:46 +0000
Message-ID: <222722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222722
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixpkgs#espeak-ng` fails to find `libasound_module_pcm_pulse.so`.

The error suggests it's looking in `alsa-lib-1.2.8` but the file in question exists in `alsa-plugins-1.2.7.1`.

### Steps To Reproduce
```console
$ nix shell nixpkgs#espeak-ng
$ espeak-ng 'hello there'
ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/qfq0kk60nq51dgn6gprs0459n3v8n1z6-alsa-lib-1.2.8/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
error: No such device or address
```
### Expected behavior

The package should find the dependencies in the nix store. The below example works and speaks "hello there" as expected.
```
$ fd libasound_module_pcm_pulse.so /nix
/nix/store/imjcafj1qka5r30hhq7yl2ibaaqrapkr-alsa-plugins-1.2.7.1/lib/alsa-lib/libasound_module_pcm_pulse.so
$ ALSA_PLUGIN_DIR=/nix/store/imjcafj1qka5r30hhq7yl2ibaaqrapkr-alsa-plugins-1.2.7.1/lib/alsa-lib/ espeak-ng 'hello there'
$ echo $?
0
```
### Additional context

This seems related to https://github.com/NixOS/nixpkgs/issues/187308, but I don't see any alsa inputs to <https://github.com/NixOS/nixpkgs/blob/c8bec3192db1fbf1fb657d0c3422ba6cac01c4df/pkgs/applications/audio/espeak-ng/default.nix#L20>, so I'm not sure whether a fix such as https://github.com/NixOS/nixpkgs/pull/168004/files would work.

### Notify maintainers

@aske

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.1-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs-22.11"`
 - channels(n8henrie): `"nixpkgs-22.11"`
 - nixpkgs: `/home/n8henrie/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222722
