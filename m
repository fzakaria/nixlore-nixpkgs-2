From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Fri, 19 Nov 2021 15:55:39 +0000
Message-ID: <138180.c974192182@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974192182
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to chime in and say that this PR is a huge upgrade. With it, 3D rendering via XWayland -- at least on Gnome -- appears to just work; Steam / Proton included.

Since others may want to follow along at home, here's how to test it. Simply put this in your configuration.nix. It may or may not work with other compositors than Gnome's; I haven't tested that.

```
 # https://github.com/NixOS/nixpkgs/pull/138180
  environment.variables.GBM_BACKENDS_PATH = "/run/opengl-driver/lib/gbm";
  nixpkgs.overlays = let
    nixpkgs-tars = "https://github.com/NixOS/nixpkgs/archive";
    pr138180 = import (fetchTarball {
      url = "${nixpkgs-tars}/49a2d9ba22d78fc60917fed918c8ebc97ed458ea.tar.gz";
      sha256 = "06frgm7a1j5d4hdxqqcjwr0dcr8a3c38pzb572smmhwfb7k07sxd";
    }) {
      config = config.nixpkgs.config; 
      system = config.nixpkgs.system;
    };
  in [(self: super: {
    egl-wayland = pr138180.egl-wayland;
  })];
```
