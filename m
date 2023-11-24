From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Fri, 24 Nov 2023 06:04:42 +0000
Message-ID: <241534.c1825187674@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1825187674
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I noticed this deprecation warning again today while doing some maintenance on my Pi and I would still appreciate some pointers on what the migration path for `boot.loader.raspberryPi.firmwareConfig` is. I use it to set a bunch of `dtparam` values to switch off various LEDs:
> > ```
> >         firmwareConfig = ''
> >           dtparam=act_led_trigger=none
> >           dtparam=act_led_activelow=off
> >           dtparam=pwr_led_trigger=default-on
> >           dtparam=pwr_led_activelow=off
> >           dtparam=eth_led0=4
> >           dtparam=eth_led1=4
> >         '';
> > ```
> 
> I have the a similar question. Does anyone know what the replacement is for driving default GPIO values via `boot.txt`?

Sort-of already in this thread :smile: 
- https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1766058744
- and even better that also does eth leds https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1766076750

> 
> ```
> firmwareConfig = ''
>     gpio=5,12,6,13,19,16=op,dl
> '';
> ```

This should still work (i.e. if it's already in the `config.txt`, you can simply remove (comment out) the `firmwareConfig` from you `configuration.nix`, better to port it to `sdImage.populateFirmwareCommands` which [#261857](https://github.com/NixOS/nixpkgs/pull/261857) turns into `sdImage.firmwarePartitionContents` so it can be built and updated manually.
