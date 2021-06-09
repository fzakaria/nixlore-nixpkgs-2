From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Wed, 09 Jun 2021 20:57:49 +0000
Message-ID: <108598.c858095726@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-858095726
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with VK_ICD_FILENAMES; i had horrible performance in Hades, for example, until i changed my configuration.nix to the following:
``` nix
boot.kernelPackages = pkgs.linuxPackages_zen;
hardware.nvidia.package = config.boot.kernelPackages.nvidia_x11;

(steam.override {
  extraLibraries = pkgs: [ pkgs.pipewire ];
  extraProfile = ''
    unset VK_ICD_FILENAMES
    export VK_ICD_FILENAMES=${config.hardware.nvidia.package}/share/vulkan/icd.d/nvidia_icd.json:${config.hardware.nvidia.package.lib32}/share/vulkan/icd.d/nvidia_icd32.json'';
})
```
it's important to mention that i'm running an optimus setup, in addition to using the linux-zen kernel (as seen above).
I think the optimus setup means that the default value of VK_ICD_FILENAMES forces loading the intel vulkan files first, causing poor performance.
Additionally, (i think) due to my use of linux-zen, merely reordering and putting `/usr/share/vulkan/icd.d/nvidia_icd.json` before the intel files doesn't work, and gives me poor performance still.
I assume this is because the icd.json points to a different version of the nvidia drivers, but i'm not knowledgeable enough to say whether this is truly the case.

My suggestion would be to generate the `VK_ICD_FILENAMES` variable from the user configuration (like the above), and if necessary, add default values for things like `hardware.nvidia.package`, and to make sure files for discrete gpus are placed before those for integrated gpus (nvidia/amd before intel). My current configuration means I would be unable to run vulkan games on the intel gpu (as i haven't added them to the list).
