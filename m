From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender: Cycles rendering too bright in NixOS 21.05
Date: Sun, 24 Oct 2021 00:22:46 +0000
Message-ID: <142701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142701
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chpatrick and I noticed that on NixOS 21.05, `blender` with its Cycles renderer renders incorrect images.

They are too bright (e.g. when loading a plain material with a texture and a simple Emission shader, or none at all).

The NixOS 21.05 (Blender 2.93.1, nixpkgs commit 056a3c1fae30d06d14b171b9023743c21a23ec1a) version renders the left one, it should render the right one:

![image](https://user-images.githubusercontent.com/399535/138575154-eb378d4a-1e9b-4f9e-81f3-f0f1c8bab3d7.png)

The rendering is correct in:

* The same version 2.93.1 of Blender on Ubuntu, bindist from the Blender website
* Nixpkgs `nixos-unstable` commit 34ad3ffe08a, which has Blender 2.93.3

Because of this, we suspect that some `blender` dependency is broken.

In particular, we suspect `opencolorio` version 1.

The working `nixos-unstable` commit 34ad3ffe08a, has Blender depend on `opencolorio` v2 directly, and v1 via `openimagio`:

```
lddtree /nix/store/9n6dkriwz0w13f9ll05jzyfhg4cywsx7-blender-2.93.2/bin/.blender-wrapped
    libOpenImageIO.so.2.2 => /nix/store/gsrrn18brsc0j956k59r2sr7dbx1k5qz-openimageio-2.2.17.0/lib/libOpenImageIO.so.2.2
        libOpenColorIO.so.1 => /nix/store/vc3dq1snamfxjf7xv72yvgbvlq3br413-opencolorio-1.1.1/lib/libOpenColorIO.so.1
    libOpenColorIO.so.2.0 => /nix/store/pvq07z4mr0vma64rcpfqcmb7k4jc5ml4-opencolorio-2.0.2/lib/libOpenColorIO.so.2.0
```

The broken 21.05 version depends only on

```
	libOpenColorIO.so.1 => /nix/store/yfyipm5b3dpaak4lfxyf40s4jkj01inr-opencolorio-1.1.1/lib/libOpenColorIO.so.1
```

So my suspicion is that the direct `opencolorio` v2 fixes it.

Since it's fixed in `unstable`, I'm just leaving this here in case other NixOS 21.05 or general Blender users find this useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142701
