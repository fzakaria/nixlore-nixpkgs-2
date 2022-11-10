From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use HIP/ROCM with Blender on a 5600G
Date: Thu, 10 Nov 2022 02:51:08 +0000
Message-ID: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nixpkgs' blender is at 3.1 at the moment so it's understandable that it doesn't work yet. Blender got real support for HIP/ROCm only at 3.3.

When the blender from nixpkgs doesnt solve the problem I use blender-bin from nix-warez.

It works pretty well with CUDA. Only thing to take care is to setup nixGL if running on a container or a non NixOS system and enable the `hardware.opengl.enable` option in NixOS.

How is the procedure to make it work with an AMD GPU? Should it work out of the box? What are the stuff I need to have enabled?

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run blender-bin#blender_3_3
2. Edit -> Preferences -> System -> HIP
3. "No compatible GPUs found for cycles ... and AMD driver version 22.10 or newer"

### Expected behavior
Blender recognizes the GPU and allows exploring it's potential

### Screenshots

![Captura de tela_2022-11-09_23-02-56](https://user-images.githubusercontent.com/15693688/200987903-b15447ae-e199-4e74-9580-ca07f7f8f7d5.png)

### Additional context
https://github.com/lucasew/nixcfg/blob/586488fb89df3387af0594742b9cede2a72818bd/nodes/whiterun/default.nix#L28

### Notify maintainers
@Madouura  @Flakebi @lovesegfault @acowley 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
lucasew@whiterun ~ 0$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221026.e6e675c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/flake/nixpkgs`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200467
