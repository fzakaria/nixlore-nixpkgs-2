From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 21:14:09 +0000
Message-ID: <111785.rc569753866@nixpkgs.nixlore.dev>
In-Reply-To: <111785.patch.d153c3fd3396@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.patch.d153c3fd3396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r569753866
X-GitHub-Login: dotlambda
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

Wishlist: Make `parse-requirements.py` discover that `python-openzwave-mqtt[mqtt-client]` depends on `asyncio-mqtt`.
Maybe we can add a few of these by hand for now (in `parse-requirements.py`, not `component-packages.nix`).
