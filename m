From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Thu, 13 Apr 2023 21:21:20 +0000
Message-ID: <129425.c1507624295@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-1507624295
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
uh... it doesn't. It complains that `/bin/python3.10: No module named pip` even though I checked it's in the wrapper scripts

My test config:
```nix
{ pkgs, config, ... }:

{
  services.home-assistant =
    { enable = true;

      package = pkgs.home-assistant.override {
        skipPip = false;
        extraComponents =
          [ "default_config"
            "mqtt"
            "ipp"
          ];
        extraPackages = python3Packages: with python3Packages;
          [ pip ];
      };
      config.default_config = {};
      config.group = "!include groups.yaml";
      config.automation = "!include automations.yaml";
      config.script = "!include scripts.yaml";
      config.scene = "!include scenes.yaml";
    };
}
```
