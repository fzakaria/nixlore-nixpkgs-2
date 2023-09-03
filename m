From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gpu-screen-recorder_1.0.0_(2022-03-23)_?= =?utf-8?q?=E2=86=92_2023-08-15?=
Date: Sun, 03 Sep 2023 16:20:14 +0000
Message-ID: <249654.c1704345724@nixpkgs.nixlore.dev>
In-Reply-To: <249654@nixpkgs.nixlore.dev>
References: <249654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249654#issuecomment-1704345724
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that error is probably because `all-packages.nix` passes in (a specific version of) `cudatoolkit`:

```
  gpu-screen-recorder = callPackage ../applications/video/gpu-screen-recorder {
    # rm me as soon as this package gains the support for cuda 11
    inherit (cudaPackages_10) cudatoolkit;
  };
```

also, if you want to keep the binary named `gpu-screen-recorder`, you could try using `makeWrapper` by hand, like is done with wine: https://github.com/NixOS/nixpkgs/blob/39104a4d5755d940517483879a3b06b28ef5ff6d/pkgs/applications/emulators/wine/base.nix#L169-L181
