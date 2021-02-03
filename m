From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 18:37:46 +0000
Message-ID: <111785.rc569652924@nixpkgs.nixlore.dev>
In-Reply-To: <111785.patch.d153c3fd3396@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.patch.d153c3fd3396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r569652924
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -970,6 +973,7 @@
>      "zodiac" = ps: with ps; [ ];
>      "zone" = ps: with ps; [ ];
>      "zoneminder" = ps: with ps; [ zm-py ];
> -    "zwave" = ps: with ps; [ homeassistant-pyozw pydispatcher ];
> +    "zwave" = ps: with ps; [ aiohttp-cors homeassistant-pyozw paho-mqtt pydispatcher ]; # missing inputs: python-openzwave-mqtt[mqtt-client]

Unless someone packages `python-openzwave-mqtt==1.4.0` (https://github.com/cgarwood/python-openzwave-mqtt) we are losing zwave support.
