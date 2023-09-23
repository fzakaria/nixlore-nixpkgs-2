From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sat, 23 Sep 2023 19:53:10 +0000
Message-ID: <241534.c1732397261@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1732397261
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I noticed this deprecation warning again today while doing some maintenance on my Pi and I would still appreciate some pointers on what the migration path for `boot.loader.raspberryPi.firmwareConfig` is. I use it to set a bunch of `dtparam` values to switch off various LEDs:

```
        firmwareConfig = ''
          dtparam=act_led_trigger=none
          dtparam=act_led_activelow=off
          dtparam=pwr_led_trigger=default-on
          dtparam=pwr_led_activelow=off
          dtparam=eth_led0=4
          dtparam=eth_led1=4
        '';
```
