From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Wed, 26 Apr 2023 17:50:29 +0000
Message-ID: <227420.c1523823956@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1523823956
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@junjihashimoto I just compared the outputs for both PRs. From what I see, in your PR `.../torch/lib` remains in libcudnn's Runpath:

```
❯ patchelf --print-rpath /nix/store/6byiddxghrj3x41qka8gx9fn8drk0szh-python3.10-torch-2.0.0/lib/python3.10/site-packages/torch/lib/libcudnn.so.8
/run/opengl-driver/lib:/nix/store/wvm2hvqdbbsp1f11463mrw8nyv678ipm-gcc-12.2.0-lib/lib:/nix/store/6byiddxghrj3x41qka8gx9fn8drk0szh-python3.10-torch-2.0.0/lib/python3.10/site-packages/torch/lib
```

On the other hand, in the current PR:

```
❯ patchelf --print-rpath /nix/store/phnjh38qgkj15s2ji0bwvw3xa4gqbb2r-python3.10-torch-2.0.0/lib/python3.10/site-packages/torch/lib/libcudnn.so.8
/run/opengl-driver/lib:/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib:/nix/store/5w5qpm9z3iyib615pdih6nvk9spv3jbv-gcc-12.2.0-libgcc/lib
```

The latter is actually expected because its DT_NEEDED doesn't declare a dependency on anything in `torch/lib`, so autoPatchelf deletes it. I see your PR also uses autoPatchelf for torch-bin though, and I cannot easily explain why it keeps the path there

---

But in the end I think we do want dependencies to be explicit. @GaetanLepage I would suggest that we just `patchelf --add-needed` as Connor did in the linked commit (fixes torchvision), and we patch `$out/${python.sitePackages}/triton/compiler.py` to `-Wl,-L/run/opengl-driver/lib` when it tries to link `libcuda.so` (fixes torch.compile), and then we call it a week and merge?
