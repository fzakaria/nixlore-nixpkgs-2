From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plexapi: 4.5.2 -> 4.6.1
Date: Fri, 11 Jun 2021 22:39:03 +0000
Message-ID: <126263.c859942583@nixpkgs.nixlore.dev>
In-Reply-To: <126263@nixpkgs.nixlore.dev>
References: <126263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126263#issuecomment-859942583
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED tests/components/plex/test_browse_media.py::test_browse_media[pyloop]
```
```
__________________________ test_browse_media[pyloop] ___________________________
[gw22] linux -- Python 3.8.9 /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8

hass = <homeassistant.core.HomeAssistant object at 0x7ffdcbd8d700>
hass_ws_client = <function hass_ws_client.<locals>.create_client at 0x7ffdc877f1f0>
mock_plex_server = <homeassistant.components.plex.server.PlexServer object at 0x7ffdcbb322b0>
requests_mock = <requests_mock.mocker.Mocker object at 0x7ffdcb7ff880>
library_movies_filtertypes = '<?xml version="1.0" encoding="UTF-8"?>\n<MediaContainer size="0" totalSize="5" allowSync="1" art="/:/resources/movie-...FieldType>\n<FieldType type="resolution">\n<Operator key="=" title="is" />\n</FieldType>\n</Meta>\n</MediaContainer>\n'

    async def test_browse_media(
        hass, hass_ws_client, mock_plex_server, requests_mock, library_movies_filtertypes
    ):
        """Test getting Plex clients from plex.tv."""
        websocket_client = await hass_ws_client(hass)

        media_players = hass.states.async_entity_ids("media_player")
        msg_id = 1

        # Browse base of non-existent Plex server
        await websocket_client.send_json(
            {
                "id": msg_id,
                "type": "media_player/browse_media",
                "entity_id": media_players[0],
                ATTR_MEDIA_CONTENT_TYPE: "server",
                ATTR_MEDIA_CONTENT_ID: "this server does not exist",
            }
        )

        msg = await websocket_client.receive_json()
        assert msg["id"] == msg_id
        assert msg["type"] == TYPE_RESULT
        assert not msg["success"]
        assert msg["error"]["code"] == ERR_UNKNOWN_ERROR

        # Browse base of Plex server
        msg_id += 1
        await websocket_client.send_json(
            {
                "id": msg_id,
                "type": "media_player/browse_media",
                "entity_id": media_players[0],
            }
        )

        msg = await websocket_client.receive_json()
        assert msg["id"] == msg_id
        assert msg["type"] == TYPE_RESULT
        assert msg["success"]
        result = msg["result"]
        assert result[ATTR_MEDIA_CONTENT_TYPE] == "server"
        assert result[ATTR_MEDIA_CONTENT_ID] == DEFAULT_DATA[CONF_SERVER_IDENTIFIER]
        # Library Sections + Special Sections + Playlists
        assert (
            len(result["children"])
            == len(mock_plex_server.library.sections()) + len(SPECIAL_METHODS) + 1
        )

        tvshows = next(iter(x for x in result["children"] if x["title"] == "TV Shows"))
        playlists = next(iter(x for x in result["children"] if x["title"] == "Playlists"))
        special_keys = list(SPECIAL_METHODS.keys())

        # Browse into a special folder (server)
        msg_id += 1
        await websocket_client.send_json(
            {
                "id": msg_id,
                "type": "media_player/browse_media",
                "entity_id": media_players[0],
                ATTR_MEDIA_CONTENT_TYPE: "server",
                ATTR_MEDIA_CONTENT_ID: f"{DEFAULT_DATA[CONF_SERVER_IDENTIFIER]}:{special_keys[0]}",
            }
        )

        msg = await websocket_client.receive_json()
        assert msg["id"] == msg_id
        assert msg["type"] == TYPE_RESULT
        assert msg["success"]
        result = msg["result"]
        assert result[ATTR_MEDIA_CONTENT_TYPE] == "server"
        assert (
            result[ATTR_MEDIA_CONTENT_ID]
            == f"{DEFAULT_DATA[CONF_SERVER_IDENTIFIER]}:{special_keys[0]}"
        )
        assert len(result["children"]) == len(mock_plex_server.library.onDeck())

        # Browse into a special folder (library)
        requests_mock.get(
            f"{mock_plex_server.url_in_use}/library/sections/1/all?includeMeta=1",
            text=library_movies_filtertypes,
        )

        msg_id += 1
        library_section_id = next(iter(mock_plex_server.library.sections())).key
        await websocket_client.send_json(
            {
                "id": msg_id,
                "type": "media_player/browse_media",
                "entity_id": media_players[0],
                ATTR_MEDIA_CONTENT_TYPE: "library",
                ATTR_MEDIA_CONTENT_ID: f"{library_section_id}:{special_keys[1]}",
            }
        )

        msg = await websocket_client.receive_json()
        assert msg["id"] == msg_id
        assert msg["type"] == TYPE_RESULT
>       assert msg["success"]
E       assert False

hass       = <homeassistant.core.HomeAssistant object at 0x7ffdcbd8d700>
hass_ws_client = <function hass_ws_client.<locals>.create_client at 0x7ffdc877f1f0>
library_movies_filtertypes = '<?xml version="1.0" encoding="UTF-8"?>\n<MediaContainer size="0" totalSize="5" allowSync="1" art="/:/resources/movie-...FieldType>\n<FieldType type="resolution">\n<Operator key="=" title="is" />\n</FieldType>\n</Meta>\n</MediaContainer>\n'
library_section_id = 1
media_players = ['media_player.plex_plex_for_android_tv_shield_android_tv']
mock_plex_server = <homeassistant.components.plex.server.PlexServer object at 0x7ffdcbb322b0>
msg        = {'error': {'code': 'unknown_error', 'message': 'Unknown error'}, 'id': 4, 'success': False, 'type': 'result'}
msg_id     = 4
playlists  = {'can_expand': True, 'can_play': False, 'children_media_class': None, 'media_class': 'directory', ...}
requests_mock = <requests_mock.mocker.Mocker object at 0x7ffdcb7ff880>
result     = {'can_expand': True, 'can_play': False, 'children': [], 'children_media_class': 'directory', ...}
special_keys = ['On Deck', 'Recently Added']
tvshows    = {'can_expand': True, 'can_play': False, 'children_media_class': 'tv_show', 'media_class': 'directory', ...}
websocket_client = <aiohttp.client_ws.ClientWebSocketResponse object at 0x7ffdcb7db790>

tests/components/plex/test_browse_media.py:111: AssertionError
```
Probably related:
```

DEBUG:requests_mock.adapter:GET https://1.2.3.4:32400/library/onDeck 200
DEBUG:requests_mock.adapter:GET https://1.2.3.4:32400/library/sections 200
DEBUG:homeassistant.components.websocket_api.http.connection:[140728017466368] Received {'id': 4, 'type': 'media_player/browse_media', 'entity_id': 'media_player.plex_plex_for_android_tv_shield_android_tv', 'media_content_type': 'library', 'media_content_id': '1:Recently Added'}
DEBUG:requests_mock.adapter:GET https://1.2.3.4:32400/library/sections/1/all?includeMeta=1&includeAdvanced=1&X-Plex-Container-Start=0&X-Plex-Container-Size=0 200
ERROR:homeassistant.components.websocket_api.http.connection:[140728017466368] Error handling message: Unknown error
Traceback (most recent call last):
  File "/build/source/homeassistant/components/websocket_api/decorators.py", line 25, in _handle_async_response
    await func(hass, connection, msg)
  File "/build/source/homeassistant/components/media_player/__init__.py", line 1107, in websocket_browse_media
    payload = await player.async_browse_media(media_content_type, media_content_id)
  File "/build/source/homeassistant/components/plex/media_player.py", line 569, in async_browse_media
    return await self.hass.async_add_executor_job(
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/concurrent/futures/thread.py", line 57, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/build/source/homeassistant/components/plex/media_browser.py", line 184, in browse_media
    items = getattr(library_or_section, method)()
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 549, in recentlyAdded
    return self.search(sort='addedAt:desc', maxresults=maxresults, libtype=libtype)
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 1238, in search
    key, kwargs = self._buildSearchKey(
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 983, in _buildSearchKey
    args['sort'] = self._validateSortFields(sort, libtype)
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 900, in _validateSortFields
    validatedSorts.append(self._validateSortField(_sort.strip(), libtype))
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 915, in _validateSortField
    filterSort = next(f for f in self.listSorts(libtype) if f.key == sortField)
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 699, in listSorts
    return self.getFilterType(libtype).sorts
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 632, in getFilterType
    return next(f for f in self.filterTypes() if f.type == libtype)
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 617, in filterTypes
    self._loadFilters()
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/library.py", line 611, in _loadFilters
    data = self._server.query(key)
  File "/nix/store/kg6kgvmy2p726zxk8xdq78rcfm0ccw2r-python3.8-PlexAPI-4.6.0/lib/python3.8/site-packages/plexapi/server.py", line 642, in query
    response = method(url, headers=headers, timeout=timeout, **kwargs)
  File "/nix/store/2yz4jdmfy0zbf38yll9z6j62a0ciyim9-python3.8-requests-2.25.1/lib/python3.8/site-packages/requests/sessions.py", line 555, in get
    return self.request('GET', url, **kwargs)
  File "/nix/store/2yz4jdmfy0zbf38yll9z6j62a0ciyim9-python3.8-requests-2.25.1/lib/python3.8/site-packages/requests/sessions.py", line 542, in request
    resp = self.send(prep, **send_kwargs)
  File "/nix/store/bg7iq3fy7zmixhzh0fcxc5bf63z565mw-python3.8-requests-mock-1.8.0/lib/python3.8/site-packages/requests_mock/mocker.py", line 131, in _fake_send
    return _original_send(session, request, **kwargs)
  File "/nix/store/2yz4jdmfy0zbf38yll9z6j62a0ciyim9-python3.8-requests-2.25.1/lib/python3.8/site-packages/requests/sessions.py", line 655, in send
    r = adapter.send(request, **kwargs)
  File "/nix/store/bg7iq3fy7zmixhzh0fcxc5bf63z565mw-python3.8-requests-mock-1.8.0/lib/python3.8/site-packages/requests_mock/adapter.py", line 258, in send
    raise exceptions.NoMockAddress(request)
requests_mock.exceptions.NoMockAddress: No mock address: GET https://1.2.3.4:32400/library/sections/1/collections?includeMeta=1&includeAdvanced=1&X-Plex-Container-Start=0&X-Plex-Container-Size=0
DEBUG:homeassistant.components.websocket_api.http.connection:[140728017466368] Sending {"id": 4, "type": "result", "success": false, "error": {"code": "unknown_error", "message": "Unknown error"}}
```
