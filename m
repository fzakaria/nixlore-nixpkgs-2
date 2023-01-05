From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Thu, 05 Jan 2023 19:53:49 +0000
Message-ID: <146583.c1372664572@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-1372664572
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. Ready for another review.

I'm still using `pkgsCross.aarch64-multiplatform.buildPackages.mesa == self` in the test, because I failed to come up with a better way which respects overriding.

Diff of `nix show-derivation .#mesa`
```diff
2c2
<   "/nix/store/k2fr6jiak5knhd0njsmid4ayv10ghjyv-mesa-22.3.2.drv": {
---
>   "/nix/store/c571blqcj2jg9dvrsjdrnm6lbbrgjjam-mesa-22.3.2.drv": {
11c11
<       "buildInputs": "/nix/store/hf4c5sf2w21ab0kwavbn0z9z14zip866-expat-2.5.0-dev /nix/store/ww46d521s4ppyijdlvkmpvxlykfmddda-llvm-14.0.6-dev /nix/store/a6bpzlvh4vrqhjg16n2h9lji6fcbfw4l-libglvnd-1.5.0-dev /nix/store/bsd5gvw94j8glk6f00q4236g8py487vw-xorgproto-2021.5 /nix/store/qjnmrid3d9q85gv6cgj6h0p72af21w79-libX11-1.8.1-dev /nix/store/ab1182v9hbh3wcwxkip3sndgcb4vfmky-libXext-1.3.4-dev /nix/store/dyafqr1ghmkiwsv3yz5ngbzl6n8smmi1-libxcb-1.14-dev /nix/store/zqmakkalal5591mbrj7lf70pfw9fdwl2-libXt-1.2.1-dev /nix/store/4vpbpgrymlhkrdbixbmq8xy0fqihzc5v-libXfixes-6.0.0-dev /nix/store/s7j2zn0rasb3zhhha4fzp3zzyy372nha-libxshmfence-1.3-dev /nix/store/v1i6li5lqkpdjqxv8hvv6kr4zaxmhdx7-libXrandr-1.5.2-dev /nix/store/s7dns7drgskk7xpr4s3kvqcc745dg9js-libffi-3.4.4-dev /nix/store/hvz4f4n3rrcjj4vklbinpjy53cj58z1y-libvdpau-1.5-dev /nix/store/ss604a0wwmsbys09pg09hggpwcgh8ac9-libelf-0.8.13 /nix/store/g4gxrixgx2lja2ippkk8i33z4fysdrlw-libXvMC-1.0.12-dev /nix/store/61nh06456bsahhlp32rv68338iy68pfa-libpthread-stubs-0.4 /nix/store/rrqpfz324x8835wvn1x99d84j8mzv2wd-openssl-3.0.7-dev /nix/store/k64d5w2pzvc8w0pli1m2gr48zn6jj5ml-wayland-1.21.0-dev /nix/store/afngscqcq2jwfkr4pb0r2ipk1sjg4paz-wayland-protocols-1.31 /nix/store/xfb8fvcdz6pbfmbvjphi5qpa66zfs8w7-libomxil-bellagio-0.9.3 /nix/store/fls4dahy09j92zj38bp6bd62hl7c8dgg-libva-minimal-2.16.0-dev /nix/store/y17mqcq9dn829g8864276s633hsvla08-libclc-14.0.6 /nix/store/7vf9kzvc14hy70c8yvd6vbn88358vv3j-clang-wrapper-14.0.6 /nix/store/zpra5ys6xafs8465bbfcf0q3wy9y0bbk-clang-14.0.6-dev /nix/store/5jnh9awh5ywi4sxcxx6i0l8f1zjjkifp-rustc-1.66.0 /nix/store/9c96x1m0q8i8i87w4i8y80xn114nv69q-rust-bindgen-0.61.0 /nix/store/lyx23zfi9w028w0rnzs55gbrpg2c9cli-SPIRV-LLVM-Translator-14.0.0 /nix/store/zybvg883al1zf2mppy301mv0xd468nx3-valgrind-3.20.0-dev",
---
>       "buildInputs": "/nix/store/hf4c5sf2w21ab0kwavbn0z9z14zip866-expat-2.5.0-dev /nix/store/ww46d521s4ppyijdlvkmpvxlykfmddda-llvm-14.0.6-dev /nix/store/a6bpzlvh4vrqhjg16n2h9lji6fcbfw4l-libglvnd-1.5.0-dev /nix/store/bsd5gvw94j8glk6f00q4236g8py487vw-xorgproto-2021.5 /nix/store/qjnmrid3d9q85gv6cgj6h0p72af21w79-libX11-1.8.1-dev /nix/store/ab1182v9hbh3wcwxkip3sndgcb4vfmky-libXext-1.3.4-dev /nix/store/dyafqr1ghmkiwsv3yz5ngbzl6n8smmi1-libxcb-1.14-dev /nix/store/zqmakkalal5591mbrj7lf70pfw9fdwl2-libXt-1.2.1-dev /nix/store/4vpbpgrymlhkrdbixbmq8xy0fqihzc5v-libXfixes-6.0.0-dev /nix/store/s7j2zn0rasb3zhhha4fzp3zzyy372nha-libxshmfence-1.3-dev /nix/store/v1i6li5lqkpdjqxv8hvv6kr4zaxmhdx7-libXrandr-1.5.2-dev /nix/store/s7dns7drgskk7xpr4s3kvqcc745dg9js-libffi-3.4.4-dev /nix/store/hvz4f4n3rrcjj4vklbinpjy53cj58z1y-libvdpau-1.5-dev /nix/store/ss604a0wwmsbys09pg09hggpwcgh8ac9-libelf-0.8.13 /nix/store/g4gxrixgx2lja2ippkk8i33z4fysdrlw-libXvMC-1.0.12-dev /nix/store/61nh06456bsahhlp32rv68338iy68pfa-libpthread-stubs-0.4 /nix/store/rrqpfz324x8835wvn1x99d84j8mzv2wd-openssl-3.0.7-dev /nix/store/k64d5w2pzvc8w0pli1m2gr48zn6jj5ml-wayland-1.21.0-dev /nix/store/afngscqcq2jwfkr4pb0r2ipk1sjg4paz-wayland-protocols-1.31 /nix/store/xfb8fvcdz6pbfmbvjphi5qpa66zfs8w7-libomxil-bellagio-0.9.3 /nix/store/fls4dahy09j92zj38bp6bd62hl7c8dgg-libva-minimal-2.16.0-dev /nix/store/zybvg883al1zf2mppy301mv0xd468nx3-valgrind-3.20.0-dev",
15c15
<       "debug": "/nix/store/p73yynva9w39i9f6v89vw3slzbmayiy6-mesa-22.3.2-debug",
---
>       "debug": "/nix/store/acr7xcvwj3liip7bcwp6z8h2v130mr7g-mesa-22.3.2-debug",
20c20
<       "depsHostHost": "",
---
>       "depsHostHost": "/nix/store/y17mqcq9dn829g8864276s633hsvla08-libclc-14.0.6 /nix/store/7vf9kzvc14hy70c8yvd6vbn88358vv3j-clang-wrapper-14.0.6 /nix/store/zpra5ys6xafs8465bbfcf0q3wy9y0bbk-clang-14.0.6-dev /nix/store/5jnh9awh5ywi4sxcxx6i0l8f1zjjkifp-rustc-1.66.0 /nix/store/9c96x1m0q8i8i87w4i8y80xn114nv69q-rust-bindgen-0.61.0 /nix/store/lyx23zfi9w028w0rnzs55gbrpg2c9cli-SPIRV-LLVM-Translator-14.0.0",
24c24
<       "dev": "/nix/store/rpqq377dr5nr8dr0nxcjwmp81gl7qmzc-mesa-22.3.2-dev",
---
>       "dev": "/nix/store/1j0d4zb4798f0rf9rkm5v48fixid999a-mesa-22.3.2-dev",
27,28c27,28
<       "drivers": "/nix/store/xjhpr3ivqp65q66y58r7a58pyavgs3bd-mesa-22.3.2-drivers",
<       "driversdev": "/nix/store/rp23p1bn862bs59igparvhlpgs9b4s1g-mesa-22.3.2-driversdev",
---
>       "drivers": "/nix/store/n42w1whg8n1zxrrs1l5w5j7miqxdpnid-mesa-22.3.2-drivers",
>       "driversdev": "/nix/store/jr4h5056344qwlk4vx0s2gv0i605b5x1-mesa-22.3.2-driversdev",
32,34c32,34
<       "opencl": "/nix/store/98s9f0yycbvqzm62k46hg6hazq46s4cf-mesa-22.3.2-opencl",
<       "osmesa": "/nix/store/cxq3cj33rhc2srdxdl1h1k7vxclh1563-mesa-22.3.2-osmesa",
<       "out": "/nix/store/pkw4jwgxnzsxds5xdd9jv2r0ji22hikv-mesa-22.3.2",
---
>       "opencl": "/nix/store/rbcg0dvd5h2a64sfppwhg9h9sly4r880-mesa-22.3.2-opencl",
>       "osmesa": "/nix/store/wqpvdnpl65q45xyg3acy76mdkmds8ddh-mesa-22.3.2-osmesa",
>       "out": "/nix/store/k95z2i313lb26i28wi8wvicskylc47wi-mesa-22.3.2",
199c199
<         "path": "/nix/store/p73yynva9w39i9f6v89vw3slzbmayiy6-mesa-22.3.2-debug"
---
>         "path": "/nix/store/acr7xcvwj3liip7bcwp6z8h2v130mr7g-mesa-22.3.2-debug"
202c202
<         "path": "/nix/store/rpqq377dr5nr8dr0nxcjwmp81gl7qmzc-mesa-22.3.2-dev"
---
>         "path": "/nix/store/1j0d4zb4798f0rf9rkm5v48fixid999a-mesa-22.3.2-dev"
205c205
<         "path": "/nix/store/xjhpr3ivqp65q66y58r7a58pyavgs3bd-mesa-22.3.2-drivers"
---
>         "path": "/nix/store/n42w1whg8n1zxrrs1l5w5j7miqxdpnid-mesa-22.3.2-drivers"
208c208
<         "path": "/nix/store/rp23p1bn862bs59igparvhlpgs9b4s1g-mesa-22.3.2-driversdev"
---
>         "path": "/nix/store/jr4h5056344qwlk4vx0s2gv0i605b5x1-mesa-22.3.2-driversdev"
211c211
<         "path": "/nix/store/98s9f0yycbvqzm62k46hg6hazq46s4cf-mesa-22.3.2-opencl"
---
>         "path": "/nix/store/rbcg0dvd5h2a64sfppwhg9h9sly4r880-mesa-22.3.2-opencl"
214c214
<         "path": "/nix/store/cxq3cj33rhc2srdxdl1h1k7vxclh1563-mesa-22.3.2-osmesa"
---
>         "path": "/nix/store/wqpvdnpl65q45xyg3acy76mdkmds8ddh-mesa-22.3.2-osmesa"
217c217
<         "path": "/nix/store/pkw4jwgxnzsxds5xdd9jv2r0ji22hikv-mesa-22.3.2"
---
>         "path": "/nix/store/k95z2i313lb26i28wi8wvicskylc47wi-mesa-22.3.2"
```
