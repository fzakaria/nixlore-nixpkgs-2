From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonraker: add useGpiod
Date: Sat, 07 Oct 2023 21:27:21 +0000
Message-ID: <237404.c1751821721@nixpkgs.nixlore.dev>
In-Reply-To: <237404@nixpkgs.nixlore.dev>
References: <237404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237404#issuecomment-1751821721
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404 
I had a try with useGpiod but it breaks on startup:
```
 [power.py:__init__()] - Power component loading devices: ['power printer']
 [server.py:load_component()] - Unable to load component: (gpio)
 Traceback (most recent call last):
   File "/nix/store/5dl2nbsz6gbpgmw3vi6j3k7j3np97ns0-moonraker-unstable-2023-08-03/lib/moonraker/server.py", line 274, in load_component
     component = load_func(config)
   File "/nix/store/5dl2nbsz6gbpgmw3vi6j3k7j3np97ns0-moonraker-unstable-2023-08-03/lib/moonraker/components/gpio.py", line 285, in load_component
     return GpioFactory(config)
   File "/nix/store/5dl2nbsz6gbpgmw3vi6j3k7j3np97ns0-moonraker-unstable-2023-08-03/lib/moonraker/components/gpio.py", line 29, in __init__
     GpioEvent.init_constants(self.gpiod)
   File "/nix/store/5dl2nbsz6gbpgmw3vi6j3k7j3np97ns0-moonraker-unstable-2023-08-03/lib/moonraker/components/gpio.py", line 226, in init_constants
     cls.EVENT_RISING_EDGE = gpiod.LineEvent.RISING_EDGE
 AttributeError: module 'gpiod' has no attribute 'LineEvent'
 [server.py:add_warning()] - Failed to load power device [power printer]
 Section [power printer], option 'pin', GPIO Component not available
```

Is libgpiod the correct version or is 2.x too new for moonraker?
I can't find any information about which libgpiod version is supported by moonraker.
