From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.6.4 -> 2021.6.5
Date: Tue, 15 Jun 2021 23:53:17 +0000
Message-ID: <126984.c861907660@nixpkgs.nixlore.dev>
In-Reply-To: <126984@nixpkgs.nixlore.dev>
References: <126984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126984#issuecomment-861907660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
___________________________ test_switch_off[pyloop] ____________________________
[gw10] linux -- Python 3.8.9 /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8
hass = <homeassistant.core.HomeAssistant object at 0x7ffe462433d0>
    async def test_switch_off(hass):
        """Test the switch can be turned off."""
        await setup_platform(hass, SWITCH_DOMAIN)
        with patch("abodepy.AbodeSwitch.switch_off") as mock_switch_off:
>           assert await hass.services.async_call(
                SWITCH_DOMAIN, SERVICE_TURN_OFF, {ATTR_ENTITY_ID: DEVICE_ID}, blocking=True
            )
hass       = <homeassistant.core.HomeAssistant object at 0x7ffe462433d0>
mock_switch_off = <MagicMock name='switch_off' id='140730077749312'>
tests/components/abode/test_switch.py:64:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
self = <homeassistant.core.ServiceRegistry object at 0x7ffe46243160>
domain = 'switch', service = 'turn_off'
service_data = {'entity_id': 'switch.test_switch'}, blocking = True
context = Context(user_id=None, parent_id=None, id='e36107c6cfcec277b31dfed16e946a70')
limit = 10, target = None
    async def async_call(
        self,
        domain: str,
        service: str,
        service_data: dict | None = None,
        blocking: bool = False,
        context: Context | None = None,
        limit: float | None = SERVICE_CALL_LIMIT,
        target: dict | None = None,
    ) -> bool | None:
        """
        Call a service.
    
        Specify blocking=True to wait until service is executed.
        Waits a maximum of limit, which may be None for no timeout.
    
        If blocking = True, will return boolean if service executed
        successfully within limit.
    
        This method will fire an event to indicate the service has been called.
    
        Because the service is sent as an event you are not allowed to use
        the keys ATTR_DOMAIN and ATTR_SERVICE in your service_data.
    
        This method is a coroutine.
        """
        domain = domain.lower()
        service = service.lower()
        context = context or Context()
        service_data = service_data or {}
        try:
            handler = self._services[domain][service]
        except KeyError:
>           raise ServiceNotFound(domain, service) from None
E           homeassistant.exceptions.ServiceNotFound: Unable to find service switch.turn_off
blocking   = True
context    = Context(user_id=None, parent_id=None, id='e36107c6cfcec277b31dfed16e946a70')
domain     = 'switch'
limit      = 10
self       = <homeassistant.core.ServiceRegistry object at 0x7ffe46243160>
service    = 'turn_off'
service_data = {'entity_id': 'switch.test_switch'}
target     = None
homeassistant/core.py:1438: ServiceNotFound
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded abode from homeassistant.components.abode
INFO:homeassistant.setup:Setting up abode
INFO:homeassistant.setup:Setup of domain abode took 0.0 seconds
DEBUG:abodepy:Cache found at: /build/source/tests/testing_config/abodepy_cache.pickle
ERROR:homeassistant.config_entries:Error setting up entry Mock Title for abode
Traceback (most recent call last):
  File "/build/source/homeassistant/config_entries.py", line 293, in async_setup
    result = await component.async_setup_entry(hass, self)  # type: ignore
  File "/build/source/homeassistant/components/abode/__init__.py", line 125, in async_setup_entry
    abode = await hass.async_add_executor_job(
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/concurrent/futures/thread.py", line 57, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/nh50h58wlw199gd1yh0v04ksxnk9fh6v-python3.8-abodepy-1.2.1/lib/python3.8/site-packages/abodepy/__init__.py", line 85, in __init__
    self._load_cache()
  File "/nix/store/nh50h58wlw199gd1yh0v04ksxnk9fh6v-python3.8-abodepy-1.2.1/lib/python3.8/site-packages/abodepy/__init__.py", line 490, in _load_cache
    loaded_cache = UTILS.load_cache(self._cache_path)
  File "/nix/store/nh50h58wlw199gd1yh0v04ksxnk9fh6v-python3.8-abodepy-1.2.1/lib/python3.8/site-packages/abodepy/utils.py", line 17, in load_cache
    with open(filename, 'rb') as handle:
FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tests/testing_config/abodepy_cache.pickle'
DEBUG:homeassistant.core:Bus:Handling <Event component_loaded[L]: component=abode>
------------------------------ Captured log call -------------------------------
INFO     homeassistant.loader:loader.py:349 Loaded abode from homeassistant.components.abode
INFO     homeassistant.setup:setup.py:217 Setting up abode
INFO     homeassistant.setup:setup.py:265 Setup of domain abode took 0.0 seconds
DEBUG    abodepy:__init__.py:489 Cache found at: /build/source/tests/testing_config/abodepy_cache.pickle
ERROR    homeassistant.config_entries:config_entries.py:356 Error setting up entry Mock Title for abode
Traceback (most recent call last):
  File "/build/source/homeassistant/config_entries.py", line 293, in async_setup
    result = await component.async_setup_entry(hass, self)  # type: ignore
  File "/build/source/homeassistant/components/abode/__init__.py", line 125, in async_setup_entry
    abode = await hass.async_add_executor_job(
  File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/concurrent/futures/thread.py", line 57, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/nh50h58wlw199gd1yh0v04ksxnk9fh6v-python3.8-abodepy-1.2.1/lib/python3.8/site-packages/abodepy/__init__.py", line 85, in __init__
    self._load_cache()
  File "/nix/store/nh50h58wlw199gd1yh0v04ksxnk9fh6v-python3.8-abodepy-1.2.1/lib/python3.8/site-packages/abodepy/__init__.py", line 490, in _load_cache
    loaded_cache = UTILS.load_cache(self._cache_path)
  File "/nix/store/nh50h58wlw199gd1yh0v04ksxnk9fh6v-python3.8-abodepy-1.2.1/lib/python3.8/site-packages/abodepy/utils.py", line 17, in load_cache
    with open(filename, 'rb') as handle:
FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tests/testing_config/abodepy_cache.pickle'
DEBUG    homeassistant.core:core.py:719 Bus:Handling <Event component_loaded[L]: component=abode>
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_stop[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_final_write[L]>
INFO:tests.common:Writing data to core.config_entries: {'version': 1, 'key': 'core.config_entries', 'data': {'entries': [{'entry_id': 'd5a8aa94ce6bd51e923f3af4d7af480f', 'version': 1, 'domain': 'abode', 'title': 'Mock Title', 'data': {'username': 'user@email.com', 'password': 'password'}, 'options': {}, 'pref_disable_new_entities': False, 'pref_disable_polling': False, 'source': 'user', 'unique_id': 'user@email.com', 'disabled_by': None}]}}
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_close[L]>
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:719 Bus:Handling <Event homeassistant_stop[L]>
DEBUG    homeassistant.core:core.py:719 Bus:Handling <Event homeassistant_final_write[L]>
INFO     tests.common:common.py:1015 Writing data to core.config_entries: {'version': 1, 'key': 'core.config_entries', 'data': {'entries': [{'entry_id': 'd5a8aa94ce6bd51e923f3af4d7af480f', 'version': 1, 'domain': 'abode', 'title': 'Mock Title', 'data': {'username': 'user@email.com', 'password': 'password'}, 'options': {}, 'pref_disable_new_entities': False, 'pref_disable_polling': False, 'source': 'user', 'unique_id': 'user@email.com', 'disabled_by': None}]}}
DEBUG    homeassistant.core:core.py:719 Bus:Handling <Event homeassistant_close[L]>
```
