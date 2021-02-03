From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 22:33:03 +0000
Message-ID: <111785.rc569799042@nixpkgs.nixlore.dev>
In-Reply-To: <111785.rc569753866@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.rc569753866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r569799042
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

Pretty sure that gets complicated fast, unless we can reuse the logic pip uses. Because `setup.py` might contain code that evaluates the list of requirements during runtime. Or they might be given in `requirements.txt` format, or `pyproject.toml`. Anyway I don't really understand why we need this, besides estimating how much effort it is to get a component running. And even with number of packages that's a very coarse metric.
