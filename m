From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: wrapCCWith without overrideCC results in linking the wrong libstdc++
Date: Mon, 10 Apr 2023 18:16:22 +0000
Message-ID: <225493.c1502141874@nixpkgs.nixlore.dev>
In-Reply-To: <225493@nixpkgs.nixlore.dev>
References: <225493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225493#issuecomment-1502141874
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case 1), you add the wrapped CC to your build inputs?

At least not explicitly, no. I do add `cuda_nvcc` to the native, and it has a setup hook which sets `CMAKE_CUDA_HOST_COMPILER`.

E.g.

```
❯ nix show-derivation --derivation github:SomeoneSerge/nix-findcudatoolkit-cmake#use-cudatoolkit-root-wrong-stdenv | rg '[Bb]uildInputs'
      "buildInputs": "/nix/store/4yg62g4gn66s9603rzdqnjv39lk8z2n4-cppzmq-4.9.0 /nix/store/g426pr0njmk1yinm24wjg0n9vck24ccj-zeromq-4.3.4",
      "nativeBuildInputs": "/nix/store/hs7nplvi947aqhqgja8v44iq64a0zhdk-auto-add-opengl-runpath-hook /nix/store/qlz2nfb0p7lbm22nqf9i9p35fz5z1xcj-cmake-3.25.3 /nix/store/nhsagnmqxvwcwlcvmlhljxxa0j0bw142-cuda_nvcc-11.7.64",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
```
