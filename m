From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 22:36:58 +0000
Message-ID: <111785.rc569801059@nixpkgs.nixlore.dev>
In-Reply-To: <111785.rc569753866@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.rc569753866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r569801059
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

Yes definitely. And since I have no idea of whether you can hook into pip's mechanism, I suggested we do it by hand for a few exceptions.
We might want to have a dict mapping e.g. `'python-openzwave-mqtt[mqtt-client]'` to `['asyncio-mqtt']` so that whenever a key doesn't exist in the dict, we can print a warning that some dependencies should be added manually.
