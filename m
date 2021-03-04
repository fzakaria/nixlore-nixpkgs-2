From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 08:12:01 +0000
Message-ID: <115016.c790415809@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790415809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two open test issues remain:
```
___________________ test_fetching_without_verify_ssl[pyloop] ___________________
[gw3] linux -- Python 3.8.8 /nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/bin/python3.8

aioclient_mock = <tests.test_util.aiohttp.AiohttpClientMocker object at 0x7fff6f657460>
hass = <homeassistant.core.HomeAssistant object at 0x7fff6f71ae20>
hass_client = <function hass_client.<locals>.auth_client at 0x7fff6f667ca0>

    async def test_fetching_without_verify_ssl(aioclient_mock, hass, hass_client):
        """Test that it fetches the given url when ssl verify is off."""
        aioclient_mock.get("https://example.com", text="hello world")

        await async_setup_component(
            hass,
            "camera",
            {
                "camera": {
                    "name": "config_test",
                    "platform": "generic",
                    "still_image_url": "https://example.com",
                    "username": "user",
                    "password": "pass",
                    "verify_ssl": "false",
                }
            },
        )
        await hass.async_block_till_done()

        client = await hass_client()

        resp = await client.get("/api/camera_proxy/camera.config_test")

>       assert resp.status == 200
E       AssertionError: assert 500 == 200
E        +  where 500 = <ClientResponse(http://127.0.0.1:43291/api/camera_proxy/camera.config_test) [500 Internal Server Error]>\n<CIMultiDictP...harset=utf-8', 'Content-Length': '26', 'Date': 'Thu, 04 Mar 2021 08:06:56 GMT', 'Server': 'Python/3.8 aiohttp/3.7.3')>\n.status

tests/components/generic/test_camera.py:76: AssertionError
```
```
__________________ test_fetching_url_with_verify_ssl[pyloop] ___________________
[gw3] linux -- Python 3.8.8 /nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/bin/python3.8

aioclient_mock = <tests.test_util.aiohttp.AiohttpClientMocker object at 0x7fff6f62dc10>
hass = <homeassistant.core.HomeAssistant object at 0x7fff6f6c2c40>
hass_client = <function hass_client.<locals>.auth_client at 0x7fff6f7dc040>

    async def test_fetching_url_with_verify_ssl(aioclient_mock, hass, hass_client):
        """Test that it fetches the given url when ssl verify is explicitly on."""
        aioclient_mock.get("https://example.com", text="hello world")

        await async_setup_component(
            hass,
            "camera",
            {
                "camera": {
                    "name": "config_test",
                    "platform": "generic",
                    "still_image_url": "https://example.com",
                    "username": "user",
                    "password": "pass",
                    "verify_ssl": "true",
                }
            },
        )
        await hass.async_block_till_done()

        client = await hass_client()

        resp = await client.get("/api/camera_proxy/camera.config_test")

>       assert resp.status == 200
E       AssertionError: assert 500 == 200
E        +  where 500 = <ClientResponse(http://127.0.0.1:38267/api/camera_proxy/camera.config_test) [500 Internal Server Error]>\n<CIMultiDictP...harset=utf-8', 'Content-Length': '26', 'Date': 'Thu, 04 Mar 2021 08:06:56 GMT', 'Server': 'Python/3.8 aiohttp/3.7.3')>\n.status

tests/components/generic/test_camera.py:103: AssertionError
```
