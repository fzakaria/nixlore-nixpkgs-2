From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudatoolkit fails to build
Date: Fri, 24 Sep 2021 13:23:19 +0000
Message-ID: <139327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139327
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fails to build with:
```none
error: builder for '/nix/store/6sl8vy7hnga3407wm9dqgxi66k7mnqp5-cudatoolkit-10.2.89.drv' failed with exit code 139;
       last 10 log lines:
       > patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/nsight-systems-2019.5.2/host-linux-x64/Plugins/QuadDPlugin/libQuadDPlugin.so...
       > patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/nsight-systems-2019.5.2/host-linux-x64/Plugins/CorePlugin/libCorePlugin.so...
       > patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/nsight-systems-2019.5.2/host-linux-x64/libQt5Sensors.so.5...
       > patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/nsight-systems-2019.5.2/host-linux-x64/libboost_iostreams.so.1.64.0...
       > patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/nsight-systems-2019.5.2/host-linux-x64/libProtobufCommProto.so...
       > patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/libnvvp/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.200.v20140603-1326/eclipse_1605.so...
       > find: '/nix/store/vdyfjrkm8fvdfwx2a9r39sn5lbig80n2-cudatoolkit-10.2.89-doc': No such file or directory
       > patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/libnvvp/nvvp...
       > patching /nix/store/vv761qax3j825pj4s46iq7c2n54s4g80-cudatoolkit-10.2.89-lib/lib/libcudart.so.10.2.89...
       > /nix/store/9jsp95c5r4pl1pdqzy9z405wj39czpwa-stdenv-linux/setup: line 100:   523 Segmentation fault      (core dumped) patchelf --set-rpath "$rpath2" --force-rpath $i
```
### Steps To Reproduce
`nix-build -E '(import <nixpkgs> {config.allowUnfree = true;}).cudatoolkit`

### Expected behavior
The package is built

### Metadata
```none
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-stable-21.05.3314.83413f47809, nixos-21.11pre317242.bc9b956714e"`
 - channels(anselmschueler): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139327
