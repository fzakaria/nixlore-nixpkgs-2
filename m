From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2022.Q3.5 -> 2022.Q4.4
Date: Tue, 10 Jan 2023 14:38:27 +0000
Message-ID: <206120.c1377377500@nixpkgs.nixlore.dev>
In-Reply-To: <206120@nixpkgs.nixlore.dev>
References: <206120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206120#issuecomment-1377377500
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi I wanted to highlight something that might be unrelated to the upgrade, but this is where I noticed it. It looks like https://github.com/GPUOpen-Drivers/AMDVLK/issues/222 where I noticed you, this could be related to nixpkgs?

The `AMD_VULKAN_ICD` env var is not behaving as expected for me. I'm using nixpkgs from this branch along with a custom mesa build from nixpkgs `staging`:

```sh
$ echo $VK_ICD_FILENAMES
/nix/store/1wqzyrv81l9rq70aid35f5bkjkkw7ajq-mesa-23.0.0-custom-drivers/share/vulkan/icd.d:/nix/store/bddkyjz95ck115qriif6cli4ba7w7929-amdvlk-2022.Q4.4/share/vulkan/icd.d

$ vulkaninfo | grep -E "(^GPU|deviceName|driverInfo)"
'DISPLAY' environment variable not set... skipping surface info
GPU0:
        deviceName        = AMD Radeon RX 6900 XT
        driverInfo      = 2022.Q4.4 (LLPC)
        driverInfo                                           = 2022.Q4.4 (LLPC)
GPU1:
        deviceName        = AMD Radeon VII
        driverInfo      = 2022.Q4.4 (LLPC)
        driverInfo                                           = 2022.Q4.4 (LLPC)
GPU2:
        deviceName        = AMD Radeon VII (RADV VEGA20)
        driverInfo      = Mesa 23.0.0-devel
        driverInfo                                           = Mesa 23.0.0-devel
GPU3:
        deviceName        = AMD Radeon RX 6900 XT (RADV NAVI21)
        driverInfo      = Mesa 23.0.0-devel
        driverInfo                                           = Mesa 23.0.0-devel
GPU4:
        deviceName        = llvmpipe (LLVM 14.0.6, 256 bits)
        driverInfo      = Mesa 23.0.0-devel (LLVM 14.0.6)
        driverInfo                                           = Mesa 23.0.0-devel (LLVM 14.0.6)
```

The mesa selection layer works as expected:

```sh
$ MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE=1 MESA_VK_DEVICE_SELECT=1002:66af vulkaninfo | grep -E "(^GPU|deviceName|driverInfo)"
'DISPLAY' environment variable not set... skipping surface info
GPU0:
        deviceName        = AMD Radeon VII (RADV VEGA20)
        driverInfo      = Mesa 23.0.0-devel
        driverInfo                                           = Mesa 23.0.0-devel
$ MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE=1 MESA_VK_DEVICE_SELECT=1002:73bf vulkaninfo | grep -E "(^GPU|deviceName|driverInfo)"
'DISPLAY' environment variable not set... skipping surface info
GPU0:
        deviceName        = AMD Radeon RX 6900 XT (RADV NAVI21)
        driverInfo      = Mesa 23.0.0-devel
        driverInfo                                           = Mesa 23.0.0-devel
```

But the `AMD_VULKAN_ICD` has no effect, returning the original list of devices: 

```sh
$ AMD_VULKAN_ICD=RADV vulkaninfo | grep -E "(^GPU|deviceName|driverInfo)"
'DISPLAY' environment variable not set... skipping surface info
GPU0:
        deviceName        = AMD Radeon RX 6900 XT
        driverInfo      = 2022.Q4.4 (LLPC)
        driverInfo                                           = 2022.Q4.4 (LLPC)
GPU1:
        deviceName        = AMD Radeon VII
        driverInfo      = 2022.Q4.4 (LLPC)
        driverInfo                                           = 2022.Q4.4 (LLPC)
GPU2:
        deviceName        = AMD Radeon VII (RADV VEGA20)
        driverInfo      = Mesa 23.0.0-devel
        driverInfo                                           = Mesa 23.0.0-devel
GPU3:
        deviceName        = AMD Radeon RX 6900 XT (RADV NAVI21)
        driverInfo      = Mesa 23.0.0-devel
        driverInfo                                           = Mesa 23.0.0-devel
GPU4:
        deviceName        = llvmpipe (LLVM 14.0.6, 256 bits)
        driverInfo      = Mesa 23.0.0-devel (LLVM 14.0.6)
        driverInfo                                           = Mesa 23.0.0-devel (LLVM 14.0.6)
```
