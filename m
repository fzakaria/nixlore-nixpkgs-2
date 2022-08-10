From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/klipper: configuration section sorting problem
Date: Wed, 10 Aug 2022 10:17:15 +0000
Message-ID: <185881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185881
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a minor issue I've discovered recently -

I'm unable to configure additional thermistor and sensor using it via `services.klipper.settings` because klipper expects `[thermistor ...]` section to come before `[temperature_sensor ...]` section.

This seems to be caused by Nix settings -> INI output which sorts the sections based on their name and after skimming the output format implementation I didn't see a way to disable sorting (not sure if it's a Nix thing or INI output thingie).

Ideally the output would match the order in which settings are defined in Nix.

Snippet with a workaround from my configuration:
```
let   
  ntc10k = pkgs.writeText "ntc10k.cfg"
  ''
  [thermistor ntc10k]
  temperature1: 25
  resistance1: 10000
  beta: 3977
  '';

<snip>

  /*  
  # XXX: we can't list this here
  # since klipper expects the definition
  # to be present in config before
  # temperature block which uses it
  # but the config sections get sorted
  # on export
  "thermistor ntc10k" = {
    temperature1 = 25;
    resistance1 = 10000;
    beta = 3977; # NTC10k brown black orange
  };
  # so we hack around using include.. which
  # comes before [temperature_sensor ..] block
  */
  "include /etc/klipper_thermistor_ntc10.cfg" = {}; 

  "temperature_sensor chamber" = { 
    sensor_type = "ntc10k";
    sensor_pin = "PF1";
  }; 
```
CC @lovesegfault @vtuan10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185881
