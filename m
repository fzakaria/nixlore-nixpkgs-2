From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatasmota: 0.2.14 -> 0.2.19
Date: Tue, 08 Jun 2021 20:53:22 +0000
Message-ID: <126250.c857133596@nixpkgs.nixlore.dev>
In-Reply-To: <126250@nixpkgs.nixlore.dev>
References: <126250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126250#issuecomment-857133596
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS x86_64, `homeassistant` fails with numerous errors along the line of:

```
        # Turn the light on and verify MQTT messages are sent
        await common.async_turn_on(hass, "light.test", brightness=192)
>       mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog", "NoDelay;Dimmer4 75", 0, False
        )
E       AssertionError: expected call not found.
E       Expected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
E       Actual: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
```
