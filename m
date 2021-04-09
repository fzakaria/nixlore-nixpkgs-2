From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/home-assistant: fix mosquitto configuration
Date: Fri, 09 Apr 2021 14:41:12 +0000
Message-ID: <118896.rc610682673@nixpkgs.nixlore.dev>
In-Reply-To: <118896.patch.75047877e34a@nixpkgs.nixlore.dev>
References: <118896@nixpkgs.nixlore.dev> <118896.patch.75047877e34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118896#discussion_r610682673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -77,12 +78,9 @@ in {
>          hass.wait_for_open_port(8123)
>          hass.succeed("curl --fail http://localhost:8123/lovelace")
>      with subtest("Toggle a binary sensor using MQTT"):
> -        # wait for broker to become available
> -        hass.wait_until_succeeds(
> -            "mosquitto_sub -V mqttv311 -t home-assistant/test -u ${mqttUsername} -P '${mqttPassword}' -W 1 -t '*'"
> -        )

FWIW: This exits with code 27 on time out now, so let's just wait for an open mqtt port instead.
