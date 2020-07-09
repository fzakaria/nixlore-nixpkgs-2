From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] home-assistant: fix zha in home-assistant
Date: Thu, 09 Jul 2020 16:53:15 +0000
Message-ID: <92801.c656238524@nixpkgs.nixlore.dev>
In-Reply-To: <92801@nixpkgs.nixlore.dev>
References: <92801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92801#issuecomment-656238524
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this basic home-assistant configuration in a VM, with the "Nortek GoControl HUSBZB-1" USB adapter, configured the ZHA integration sucessfully.
```nix
{
  users.users.root.initialPassword = "homeroot";
  users.users.hass.extraGroups = [ "dialout" ];
  networking.firewall.enable = false;

  services.home-assistant = {
    enable = true;
    config = {
      homeassistant = {
        name = "NixOS";
        time_zone = "America/New_York";
      };
      frontend = { };
      http = {
        server_host = "0.0.0.0";
        server_port = 8123;
      };
      history = { };
      logbook = { };
      map = { };
      sensor = [
        {
          platform = "yr";
          name = "Weather";
        }
      ];
      tts = [ { platform = "google_translate"; } ];
      zha = {
        database_path = "/var/lib/hass/zigbee.db";
        enable_quirks = false;
      };
      logger = {
        default = "info";
        logs = {
          "homeassistant.core" = "debug";
          "homeassistant.components.zha" = "debug";
          "bellows.zigbee.application" = "debug";
          "bellows.ezsp" = "debug";
          "zigpy" = "debug";
          "zigpy_cc" = "debug";
          "zigpy_deconz.zigbee.application" = "debug";
          "zigpy_deconz.api" = "debug";
          "zigpy_xbee.zigbee.application" = "debug";
          "zigpy_xbee.api" = "debug";
          "zigpy_zigate" = "debug";
          "zhaquirks" = "debug";
        };
      };
    };
  };
}
```
