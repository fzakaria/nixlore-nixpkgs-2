From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohue: 2.5.1 -> 2.6.1
Date: Tue, 03 Aug 2021 04:44:45 +0000
Message-ID: <132455.c891520152@nixpkgs.nixlore.dev>
In-Reply-To: <132455@nixpkgs.nixlore.dev>
References: <132455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132455#issuecomment-891520152
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could i get this flake test disabled... it's really annoying to have a 30min test suite fail consistently on the same test case:
```
____________________ test_device_cluster_attributes[pyloop] ____________________
[gw54] linux -- Python 3.9.5 /nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/bin/python3.9

zha_client = <aiohttp.client_ws.ClientWebSocketResponse object at 0x7ffdc2768e50>

    async def test_device_cluster_attributes(zha_client):
        """Test getting device cluster attributes."""
        await zha_client.send_json(
            {
                ID: 5,
                TYPE: "zha/devices/clusters/attributes",
                ATTR_ENDPOINT_ID: 1,
                ATTR_IEEE: IEEE_SWITCH_DEVICE,
                ATTR_CLUSTER_ID: 6,
                ATTR_CLUSTER_TYPE: CLUSTER_TYPE_IN,
            }
        )

        msg = await zha_client.receive_json()

        attributes = msg["result"]
>       assert len(attributes) == 4
E       AssertionError: assert 5 == 4
E        +  where 5 = len([{'id': 0, 'name': 'on_off'}, {'id': 16384, 'name': 'global_scene_control'}, {'id': 16385, 'name': 'on_time'}, {'id': 16386, 'name': 'off_wait_time'}, {'id': 16387, 'name': 'start_up_on_off'}])

attributes = [{'id': 0, 'name': 'on_off'}, {'id': 16384, 'name': 'global_scene_control'}, {'id': 16385, 'name': 'on_time'}, {'id': 16386, 'name': 'off_wait_time'}, {'id': 16387, 'name': 'start_up_on_off'}]
msg        = {'id': 5, 'result': [{'id': 0, 'name': 'on_off'}, {'id': 16384, 'name': 'global_scene_control'}, {'id': 16385, 'name':..., {'id': 16386, 'name': 'off_wait_time'}, {'id': 16387, 'name': 'start_up_on_off'}], 'success': True, 'type': 'result'}
zha_client = <aiohttp.client_ws.ClientWebSocketResponse object at 0x7ffdc2768e50>

tests/components/zha/test_api.py:139: AssertionError
```
