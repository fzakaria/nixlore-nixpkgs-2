From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.autoAddOpenGLRunpathHook: don't skip shared libraries
Date: Tue, 22 Aug 2023 00:23:25 +0000
Message-ID: <250639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250639
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes


Hotfix for https://github.com/NixOS/nixpkgs/pull/245789#issuecomment-1687215040:

> I was wrong about [the] `.interp` [section of an ELF file]: only dynamically linked _executables_ [, as opposed to libraries,] got it, as far as I now understand
> 
> On the other hand, testing for `--print-rpath` (the `.dynamic` section [of the ELF]) gives:
> 
> ```
> ❯ patchelf --print-rpath /nix/store/yzi9jfm4faias1zmf91iwlrd90r433rz-cuda_cudart-11.8.89/lib/libcudart.so.11.8.89
> $ORIGIN
> ❯ # On a static binary:
> ❯ patchelf --print-rpath ./result/bin/wpa_supplicant
> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
> ```


## Things done

```
❯ nix build -f with-my-cuda.nix cudaPackages.cuda_cudart 
❯ patchelf --print-rpath result/lib/libcudart.so.11.0
/run/opengl-driver/lib:$ORIGIN
```


## Things NOT done

I didn't test if @de11n's original use-case (static libraries) is still handled correctly

We should write an automated test which would verify that the hook

- when used with a shared (i.e. dynamic) library in the outputs does actually prefix the runpath;
- when used with a static library and `NIX_DEBUG=1` does produce a message about the library presumed static, and does indeed leave the file intact;
- same for executables

We should also set up GPU-enabled tests, including one that would verify `torch.cuda.is_available()`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250639
base-commit: a1a55a20a6a4687bd6ec69638a27047a9ba0fbb3
