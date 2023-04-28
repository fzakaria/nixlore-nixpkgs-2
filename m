From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Fri, 28 Apr 2023 00:43:11 +0000
Message-ID: <228586.c1526821687@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1526821687
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instructing the host to not use my secondary GPU doesn't do anything:
```console
$ nix-shell -p pciutils --run "lspci -Dnn | grep -i NVIDIA"
0000:0c:00.0 VGA compatible controller [0300]: NVIDIA Corporation GP106 [GeForce GTX 1060 6GB] [10de:1c03] (rev a1)
0000:0c:00.1 Audio device [0403]: NVIDIA Corporation GP106 High Definition Audio Controller [10de:10f1] (rev a1)
```
```nix
{
  boot.kernelParams = [
    "pci-stub.ids=10de:1c03,10de:10f1"
  ];
}
```

Neither this:
```console
$ nix-shell -p glxinfo --run "DRI_PRIME=0 glxinfo | grep Device"
    Device: llvmpipe (LLVM 15.0.7, 256 bits) (0xffffffff)
```
