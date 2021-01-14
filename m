From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Thu, 14 Jan 2021 16:50:57 +0000
Message-ID: <108739.c760321777@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-760321777
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Commit a1701cd should cover all user cases. Tested:

```nix
{
      services.redshift = {
        enable = true;
        settings = {
          redshift = {
            temp-day = 1500;
            temp-night = 1500;
            dawn-time = "6:00-7:45";
            dusk-time = "18:35-20:15";
            gamma = 0.8;
            fade = 0;
          };
        };
      };
}
```

```nix
{
      location = {
        provider = "manual";
        latitude = 0.0;
        longitude = 0.0;
      };

      services.redshift = {
        enable = true;
        settings = {
          redshift = {
            temp-day = 1500;
            temp-night = 1500;
            gamma = 0.8;
            fade = 0;
          };
        };
      };
}
```

```nix
{
      location = {
        provider = "geoclue2";
      };

      services.redshift = {
        enable = true;
        settings = {
          redshift = {
            temp-day = 1500;
            temp-night = 1500;
            gamma = 0.8;
            fade = 0;
          };
        };
      };
}
```

Also these fails as excepted:

```nix
{
      services.redshift = {
        enable = true;
        settings = {
          redshift = {
            temp-day = 1500;
            temp-night = 1500;
            dawn-time = "6:00-7:45";
            gamma = 0.8;
            fade = 0;
          };
        };
      };
}
```

```nix
{
      services.redshift = {
        enable = true;
        settings = {
          redshift = {
            temp-day = 1500;
            temp-night = 1500;
            gamma = 0.8;
            fade = 0;
          };
        };
      };
}
```
