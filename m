From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Thu, 10 Nov 2022 06:19:55 +0000
Message-ID: <200467.c1309827900@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1309827900
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest also doing this in your nix config.
```nix
{ pkgs, ... }:

{
  hardware.opengl.extraPackages = with pkgs; [
    rocm-opencl-icd
    rocm-opencl-runtime
  ];
}
```
