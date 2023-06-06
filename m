From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Tue, 06 Jun 2023 23:48:41 +0000
Message-ID: <202454.c1579609974@nixpkgs.nixlore.dev>
In-Reply-To: <202454@nixpkgs.nixlore.dev>
References: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454#issuecomment-1579609974
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's [bundled with the actual nvidia driver](https://github.com/NixOS/nixpkgs/blob/a4b903646ce5f446877662a851ab1cc206b4d708/pkgs/os-specific/linux/nvidia-x11/builder.sh#L112), and by default NixOS uses the shared lib from the driver. You need to put actual work in to use the `egl-wayland` package:

```nix
{
  environment.etc."egl/egl_external_platform.d".source = let
    nvidia_wayland = pkgs.writeText "10_nvidia_wayland.json" ''
      {
          "file_format_version" : "1.0.0",
          "ICD" : {
              "library_path" : "${flake-inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.egl-wayland}/lib/libnvidia-egl-wayland.so"
          }
      }
    '';
    nvidia_gbm = pkgs.writeText "15_nvidia_gbm.json" ''
      {
          "file_format_version" : "1.0.0",
          "ICD" : {
              "library_path" : "${config.hardware.nvidia.package}/lib/libnvidia-egl-gbm.so.1"
          }
      }
    '';
  in
    lib.mkForce (pkgs.runCommandLocal "nvidia-egl-hack" {} ''
      mkdir -p $out
      cp ${nvidia_wayland} $out/10_nvidia_wayland.json
      cp ${nvidia_gbm} $out/15_nvidia_gbm.json
    '');
}
```

With that, I can in fact run webgl in Firefox.

I'm not sure this is actionable; the bug is in the libraries bundled with the nvidia driver. Even though we apparently build our own version of it downstream, the actual `hardware.nvidia` module uses the bundled libraries.

I don't quite understand where the `egl-wayland` package is even used, outside of crazy hacks like the one above. Should we be trying to use the `egl-wayland` package instead of the bundled libraries?
