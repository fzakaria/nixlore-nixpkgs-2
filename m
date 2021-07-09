From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda on wsl can't detect gpu
Date: Fri, 09 Jul 2021 23:05:03 +0000
Message-ID: <129702.c877500638@nixpkgs.nixlore.dev>
In-Reply-To: <129702@nixpkgs.nixlore.dev>
References: <129702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129702#issuecomment-877500638
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using https://github.com/Trundle/NixOS-WSL and following https://github.com/grahamc/nixos-cuda-example 
i appended this to my configuration.nix
```nix
{
systemd.services.nvidia-control-devices = {
  wantedBy = [ "multi-user.target" ];
  serviceConfig.ExecStart = "${pkgs.linuxPackages.nvidia_x11.bin}/bin/nvidia-smi";
};
nixpkgs.config.allowUnfree = true;

environment.systemPackages = with pkgs; [
  linuxPackages.nvidia_x11
  cudatoolkit
];
}
```
I can't install the nvidia driver probably due to this? https://github.com/NixOS/nixpkgs/issues/124753#issuecomment-851587531
`sudo nixos-rebuild switch` also fails with:
> No package 'cairo-xlib' found

otherwise NixOS on WSL also behaves the exact the same as nix on ubuntu on WSL if I follow the steps described above.
