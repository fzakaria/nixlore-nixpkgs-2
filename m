From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 17 Jan 2025 08:36:59 +0000
Message-ID: <225743.c2597703192@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2597703192
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partial success on Dell XPS 9340, but everything is still a bit broken.
nix-info
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 24.11 (Vicuna), 24.11.20250115.e24b4c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source`
```
as suggested in the blog post we need a kernel patch for the driver
```
    boot.kernelPatches = [
      {
        name = "dell-webcam-ipu6";
        patch = (pkgs.fetchurl {
          name = "ov02c10.patch";
          url = "https://lore.kernel.org/linux-media/20241219175128.40871-1-heimir.sverrisson@gmail.com/raw";
          hash = "sha256-J0JoLjKSGTlX8wyA8KBbmeE0dyH1VkUZi1imipgPMww=";
        });
      }
    ];
```

With this the camera works if I boot with
```
  hardware.ipu6.enable = false; # webcam
  hardware.ipu6.platform = "ipu6epmtl"; # webcam
```
and then `switch` in the booted state to a config with `hardware.ipu6.enable = true`.
It does not work if I reboot with true and then I also get some stability issues, in particular wake from sleep does not work anymore.

At least now I know that it can work in principle.
