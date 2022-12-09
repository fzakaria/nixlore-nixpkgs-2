From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: realesrgan-ncnn-vulkan: missing models
Date: Fri, 09 Dec 2022 16:52:25 +0000
Message-ID: <205331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205331
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the help output of realesrgan-ncnn-vulkan, it lists the models that should be available for use (I think)

```
Usage: realesrgan-ncnn-vulkan -i infile -o outfile [options]...

  -h                   show this help
  -v                   verbose output
  -i input-path        input image path (jpg/png/webp) or directory
  -o output-path       output image path (jpg/png/webp) or directory
  -s scale             upscale ratio (can be 2, 4. default=4)
  -t tile-size         tile size (>=32/0=auto, default=0) can be 0,0,0 for multi-gpu
  -m model-path        folder path to pre-trained models(default=/nix/store/ymkk9hdpv4kgmrsmzrg7hlqrxz0587yg-Real-ESRGAN-ncnn-vulkan-0.1.3.2/share/models)
  -n model-name        model name (default=realesrgan-x4plus, can be realesrgan-x4plus | realesrgan-x4plus-anime | realesrnet-x4plus | RealESRGANv2-animevideo-xsx2 | RealESRGANv2-animevideo-xsx4 | RealESRGANv2-anime-xsx2 | RealESRGANv2-anime-xsx4)
  -g gpu-id            gpu device to use (default=auto) can be 0,1,2 for multi-gpu
  -j load:proc:save    thread count for load/proc/save (default=1:2:2) can be 1:2,2,2:2 for multi-gpu
  -x                   enable tta mode
  -f format            output image format (jpg/png/webp, default=ext/png)

```

That said, the last 2 models RealESRGANv2-anime-xsx2 and RealESRGANv2-anime-xsx4 aren't present in the models folder

```
ls /nix/store/ymkk9hdpv4kgmrsmzrg7hlqrxz0587yg-Real-ESRGAN-ncnn-vulkan-0.1.3.2/share/models/
RealESRGANv2-animevideo-xsx2.bin    RealESRGANv2-animevideo-xsx4.bin    realesrgan-x4plus-anime.bin    realesrgan-x4plus.bin    realesrnet-x4plus.bin
RealESRGANv2-animevideo-xsx2.param  RealESRGANv2-animevideo-xsx4.param  realesrgan-x4plus-anime.param  realesrgan-x4plus.param  realesrnet-x4plus.param
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to use those models with realesrgan-ncnn-vulkan
2. Get the error messages (fopen $model can't be opened)

### Expected behavior
The models are there and usable.

### Notify maintainers
@TilCreator 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11-zen1, NixOS, 23.05 (Stoat), 23.05pre433539.2787fc7d1e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(m911t): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205331
