From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-upnp-client: 0.19.1 -> 0.19.2
Date: Sat, 07 Aug 2021 21:17:21 +0000
Message-ID: <133005.c894707859@nixpkgs.nixlore.dev>
In-Reply-To: <133005@nixpkgs.nixlore.dev>
References: <133005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133005#issuecomment-894707859
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be reasonable to also disable the test `test_deferred_callback_url` for darwin, because it appears the test is just unprepared for `async_get_local_ip` returning an `AF_INET6` address:
```
_______________ TestUpnpEventHandler.test_deferred_callback_url ________________

self = <tests.test_upnp_client.TestUpnpEventHandler object at 0x1072aba30>

    @pytest.mark.asyncio
    async def test_deferred_callback_url(self):
        """Test creating a UpnpEventHandler with unspecified host and port."""
        requester = UpnpTestRequester(RESPONSE_MAP)
        factory = UpnpFactory(requester)
        device = await factory.async_create_device("http://localhost:1234/dmr")
        event_handler = UpnpEventHandler(
            "http://{host}:{port}", requester, {socket.AF_INET: 11302}
        )
    
        service = device.service("urn:schemas-upnp-org:service:RenderingControl:1")
>       callback_url = await event_handler.async_callback_url_for_service(service)

tests/test_upnp_client.py:566: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <async_upnp_client.event_handler.UpnpEventHandler object at 0x1073a3a60>
service = <UpnpService(urn:upnp-org:serviceId:RenderingControl, uuid:00000000-0000-0000-0000-000000000000)>

    async def async_callback_url_for_service(self, service: UpnpService) -> str:
        """Determine a URL for the service to call back on.
    
        This can vary based on the service device's IP address.
        """
        _LOGGER.debug("Determine callback URL for: %s", service)
    
        # Shortcut when callback_url can be determined without connecting to the
        # service device
        if "{host}" not in self._callback_url and (
            len(self.listen_ports) == 1 or "{port}" not in self._callback_url
        ):
            return self.callback_url
    
        # Figure out how this host connects to the device, then infer how the
        # device can connect back
        device_host = urllib.parse.urlparse(service.device.device_url).netloc
        addr_family, local_host = await async_get_local_ip(device_host)
>       port = self.listen_ports[addr_family]
E       KeyError: <AddressFamily.AF_INET6: 30>

async_upnp_client/event_handler.py:95: KeyError
```
This would fix this package for macos. Tested 10.15.

`nixpkgs-review` happy on nixos x86_64.
