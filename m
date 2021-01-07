From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 03:44:39 +0000
Message-ID: <108625.c755864115@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#issuecomment-755864115
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the changes in 460e276, the following config file:

```nix
{
  location.provider = "geoclue2";

  services = {
    redshift = {
      enable = true;
      temperature = {
        day = 5500;
        night = 3700;
      };
      gamma = {
        day = 1.0;
        night = 0.8;
      };
      package = pkgs.unstable.redshift;
      executable = "/bin/redshift-gtk";
      extraConfig = {
        randr = {
          display = 0;
        };
     };
    };
  };
}
```
```
[randr]
screen=0

[redshift]
brightness-day=1.000000
brightness-night=1.000000
fade=1
gamma-day=1.000000
gamma-night=0.800000
location-provider=geoclue2
temp-day=5500
temp-night=3700
```

This worked great! Thanks for the suggestion @sumnerevans.

Can you review again?
