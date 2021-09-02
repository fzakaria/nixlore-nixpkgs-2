From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Thu, 02 Sep 2021 14:00:44 +0000
Message-ID: <136402.c911717440@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-911717440
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way to enable OpenCL (taken from @sbruder  https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-910303664)
```
{ pkgs, ... }:
{
  hardware.opengl =
    let
      pkgsMesaClover = import
        (pkgs.fetchFromGitHub {
          owner = "sbruder";
          repo = "nixpkgs";
          rev = "41d33334ec2d07da8f5bd0f3749949241c42266b";
          sha256 = "sha256-sA/kwZ8kXuRC/sLjja2ISpyTnlEwZjifyYeiz9hFWRE=";
        })
        { inherit (pkgs) system; };
    in
    {
      package = pkgsMesaClover.mesa-opencl.drivers;
      extraPackages = [
        pkgsMesaClover.mesa-opencl
      ];
    };
}
```
does not required mass-rebuild because of `mesa` compiled with different flags, and open a space to abandon the `enableOpelCL` flag at all.
Just to compile `mesa` always as though `enableOpelCL=true`, but copy the drivers which bring huge `clang` closure to a separate output.
And then just `hardware.opengl.package = pkgs.mesa.opencl-drivers;` to enable OpenCL (not the dot is after `mesa`, not `mesa-opencl`)
Will it work ?
