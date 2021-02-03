From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 21:16:26 +0000
Message-ID: <111785.rc569755240@nixpkgs.nixlore.dev>
In-Reply-To: <111785.rc569753866@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.rc569753866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r569755240
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -599,7 +603,7 @@
>      "otp" = ps: with ps; [ pyotp ];
>      "ovo_energy" = ps: with ps; [ ]; # missing inputs: ovoenergy
>      "owntracks" = ps: with ps; [ pynacl aiohttp-cors hass-nabucasa paho-mqtt ];
> -    "ozw" = ps: with ps; [ aiohttp-cors paho-mqtt ]; # missing inputs: python-openzwave-mqtt[mqtt-client]
> +    "ozw" = ps: with ps; [ aiohttp-cors homeassistant-pyozw paho-mqtt pydispatcher python-openzwave-mqtt ];

So you want it to also show missing transitive dependencies? How would we know this? I only noticed that after I looked at python-openzwave-mqtt's setup.py myself.
