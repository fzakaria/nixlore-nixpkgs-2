From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home Assistant ONVIF integration
Date: Wed, 16 Feb 2022 21:25:14 +0000
Message-ID: <160351.c1042324698@nixpkgs.nixlore.dev>
In-Reply-To: <160351@nixpkgs.nixlore.dev>
References: <160351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160351#issuecomment-1042324698
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly gave this a try over at https://github.com/felschr/nixpkgs/tree/hass-onvif, but it doesn't work yet and I'm not sure why.
This is the error I see in Home Assistant's logs:
```
Logger: homeassistant.config_entries
Source: config_entries.py:735
First occurred: 22:21:56 (1 occurrences)
Last logged: 22:21:56
Error occurred loading configuration flow for integration onvif: No module named 'onvif'
```

And this is my test configuration:
```nix
services.home-assistant = {
  enable = true;
  openFirewall = true;
  package = (pkgs.home-assistant.overrideAttrs (oldAttrs: rec {
    doCheck = false;
    doInstallCheck = false;
  })).override {
    extraPackages = ps: [ ];
    extraComponents = [ "onvif" ];
  };
  config = {
    homeassistant = {
      internal_url = "http://localhost:8123";
    };
    default_config = { };
    ffmpeg.ffmpeg_bin = "${pkgs.ffmpeg}/bin/ffmpeg";
  };
};
```
