From: "Valpha80" <Valpha80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration not working on chromium based browsers
Date: Wed, 12 Mar 2025 15:33:16 +0000
Message-ID: <249152.c2718290430@nixpkgs.nixlore.dev>
In-Reply-To: <249152@nixpkgs.nixlore.dev>
References: <249152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249152#issuecomment-2718290430
X-GitHub-Login: Valpha80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on Unstable Nixos under Wayland (KDE Plasma 6)

Same info in gpu page for Vivaldi and Brave:
![Image](https://github.com/user-attachments/assets/ae0a289a-ed37-42e0-a30e-37d9010f6254)

```shell
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05beta763342.10069ef4cf86`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

And I have an Nvidia 2070 Super GPU

**Edit:** After checking a bit the command from @paveloom and fiding that there is also an Nvidia file in that same folder; I can confirm that staring Vivaldi with this command does enable the GPU acceleration:

```shell
VK_LOADER_DEBUG=driver \
VK_ADD_DRIVER_FILES=/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.x86_64.json \
vivaldi --enable-features=VaapiVideoDecoder,VaapiIgnoreDriverChecks,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE
```

![Image](https://github.com/user-attachments/assets/54e74ec4-a106-487a-bf0c-1029a6f6992b)

Now my question is; does anyone knows how to configure that in a NixOS way so that the .desktop files for vivaldi and brave would do something similar ?
