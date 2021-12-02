From: "Lahvuun" <Lahvuun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] home-assistant: downgrade dependencies
Date: Thu, 02 Dec 2021 16:19:24 +0000
Message-ID: <148242.c984780988@nixpkgs.nixlore.dev>
In-Reply-To: <148242@nixpkgs.nixlore.dev>
References: <148242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148242#issuecomment-984780988
X-GitHub-Login: Lahvuun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the correct way to try the PR but it seems to have helped:
```Nix
{
  package = (let
    pkgs = import (builtins.fetchTarball {
      name = "21.11-fix-home-assistant";
      url =
        "https://github.com/NixOS/nixpkgs/archive/4763215938fa2fc92827458deaae6e7ad17f4bfb.tar.gz";
      sha256 = "1za5zqjf83x9d1gyihsf64qrfaw9wwxhk6qgq7nd6wr5f4n46sjg";
    }) { };
  in pkgs.home-assistant.override {
    extraComponents = [ "default_config" "met" "ffmpeg" ];
  }).overrideAttrs (_: { doInstallCheck = false; });
}
```
home-assistant builds and works with `aiohttp-3.7.4.post0` now.
