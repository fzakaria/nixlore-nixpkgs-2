From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.5.3 -> 2021.5.4
Date: Sat, 15 May 2021 19:08:14 +0000
Message-ID: <123056.c841710053@nixpkgs.nixlore.dev>
In-Reply-To: <123056@nixpkgs.nixlore.dev>
References: <123056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123056#issuecomment-841710053
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mobile app issue reproduced on my RPi4 (aarch64-linux).
```python
____________________ test_webhook_handle_get_config[pyloop] ____________________
[gw1] linux -- Python 3.8.9 /nix/store/7i305r9i4rsb1hmqwkdmphjf430niq3l-python3-3.8.9/bin/python3.8

hass = <homeassistant.core.HomeAssistant object at 0xffffc9ec6fa0>
create_registrations = ({'cloudhook_url': None, 'remote_ui_url': None, 'secret': '00c930ab9c1c724ab514ac14ac40a410ad7bf089b6f23cef4e6e9b27833...emote_ui_url': None, 'secret': None, 'webhook_id': 'd62002d044f9307156434143a8ee16587c591093f500721ef3fe0e3c823b82ba'})
webhook_client = <aiohttp.test_utils.TestClient object at 0xffffc9c874f0>

    async def test_webhook_handle_get_config(hass, create_registrations, webhook_client):
        """Test that we can get config properly."""
        resp = await webhook_client.post(
            "/api/webhook/{}".format(create_registrations[1]["webhook_id"]),
            json={"type": "get_config"},
        )
    
        assert resp.status == 200
    
        json = await resp.json()
        if "components" in json:
            json["components"] = set(json["components"])
        if "allowlist_external_dirs" in json:
            json["allowlist_external_dirs"] = set(json["allowlist_external_dirs"])
    
        hass_config = hass.config.as_dict()
    
        expected_dict = {
            "latitude": hass_config["latitude"],
            "longitude": hass_config["longitude"],
            "elevation": hass_config["elevation"],
            "unit_system": hass_config["unit_system"],
            "location_name": hass_config["location_name"],
            "time_zone": hass_config["time_zone"],
            "components": hass_config["components"],
            "version": hass_config["version"],
            "theme_color": "#03A9F4",  # Default frontend theme color
        }
    
>       assert expected_dict == json
E       AssertionError: assert {'components'...st home', ...} == {'components'...st home', ...}
E         Omitting 8 identical items, use -vv to show
E         Differing items:
E         {'theme_color': '#03A9F4'} != {'theme_color': 'blue'}
E         Use -v to get the full diff
```
