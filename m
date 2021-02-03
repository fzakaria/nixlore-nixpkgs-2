From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 21:46:23 +0000
Message-ID: <111785.rc569772189@nixpkgs.nixlore.dev>
In-Reply-To: <111785.rc569652924@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.rc569652924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r569772189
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

From the release notes:

> Z-Wave
>
> The old zwave integration is now considered legacy and deprecated. This integration is still based on OpenZwave 1.4, which has been out of active maintenance for quite some time now.
>
> Alternatively, you can move to one of the other Z-Wave solutions Home Assistant offers:
>
>   -  OpenZWave (currently not maintained)
>
>   -  Z-Wave JS (introduced in this release, recommended)

So for maintained zwave support someone needs to package up `zwave-js-server-python`.
