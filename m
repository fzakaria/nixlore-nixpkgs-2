From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 01:15:39 +0000
Message-ID: <108739.c756484898@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-756484898
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests:

From this config
```nix
{
    location.provider = "geoclue2";
    services.redshift = {
      enable = true;
      settings = {
        general = {
          temp-day = 5500;
          temp-night = 3700;
          gamma = 0.8;
          fade = 1;
        };
      };
      package = pkgs.unstable.gammastep;
      executable = "/bin/gammastep-indicator";
    };
}
```
Result `redshift.conf` file:
```
[general]
gamma=0.800000
temp-day=5500
temp-night=3700
```

Backwards compatibility:

```nix
{
    location = {
      provider = "manual";
      latitude = -23.3;
      longitude = -46.6;
    };

    redshift = {
      enable = true;
      temperature = {
        day = 5500;
        night = 3700;
      };
      brightness = {
        day = 1;
        night = 0.8;
      };
    };
}
```

Result `redshift.conf` file:
```
[manual]
lat=-23.300000
lon=-46.600000

[redshift]
brightness-day=1
brightness-night=0.800000
temp-day=5500
temp-night=3700
```
