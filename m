From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Mon, 21 Aug 2023 23:56:56 +0000
Message-ID: <245789.c1687215040@nixpkgs.nixlore.dev>
In-Reply-To: <245789@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#issuecomment-1687215040
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ patchelf --print-interpreter /nix/store/yzi9jfm4faias1zmf91iwlrd90r433rz-cuda_cudart-11.8.89/lib/libcudart.so.11.8.89
patchelf: cannot find section '.interp'. The input file is most likely statically linked
```

I was wrong about `.interp` (only dynamically linked _executables_ got it, afaiu)

On the other hand, testing for `--print-rpath` (the `.dynamic` section) gives:

```
❯ patchelf --print-rpath /nix/store/yzi9jfm4faias1zmf91iwlrd90r433rz-cuda_cudart-11.8.89/lib/libcudart.so.11.8.89
$ORIGIN
❯ # On a static binary:
❯ patchelf --print-rpath ./result/bin/wpa_supplicant
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
```
