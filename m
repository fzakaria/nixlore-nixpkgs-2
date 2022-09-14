From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Wed, 14 Sep 2022 18:22:48 +0000
Message-ID: <165188.c1247144176@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1247144176
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to this PR's commit, was able to build and switch, however not sure if I'm missing a config setting to properly test, I've done

```
  hardware.nvidia.prime = {
    offload.enable = true;
    offload.enableOffloadCmd = true;
    reverse_sync.enable = true;
    allowExternalGpu = true;

    # Bus ID of the Intel GPU. You can find it using lspci, either under 3D or VGA
    intelBusId = "PCI:0:2:0";

    # Bus ID of the NVIDIA GPU. You can find it using lspci, either under 3D or VGA
    nvidiaBusId = "PCI:1:0:0";

  };
```
But, connecting a monitor via HDMI doesn't do much. Am I missing something? 

Thanks!
