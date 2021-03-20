From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyflunearyou: switch to disabledTestPaths
Date: Sat, 20 Mar 2021 23:42:57 +0000
Message-ID: <117075.c803479332@nixpkgs.nixlore.dev>
In-Reply-To: <117075@nixpkgs.nixlore.dev>
References: <117075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117075#issuecomment-803479332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The home-assistant tests are failing now.
```
____________________________ test_step_user[pyloop] ____________________________
[gw15] linux -- Python 3.8.8 /nix/store/qc8pkj3ypmgs1izgq70z7p9vbzanxxbc-python3-3.8.8/bin/python3.8
hass = <homeassistant.core.HomeAssistant object at 0xffff50cfc220>
    async def test_step_user(hass):
        """Test that the user step works."""
        conf = {CONF_LATITUDE: "51.528308", CONF_LONGITUDE: "-0.3817765"}
    
        with patch(
            "homeassistant.components.flunearyou.async_setup_entry", return_value=True
        ), patch("pyflunearyou.cdc.CdcReport.status_by_coordinates"):
>           result = await hass.config_entries.flow.async_init(
                DOMAIN, context={"source": SOURCE_USER}, data=conf
            )
tests/components/flunearyou/test_config_flow.py:61: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
homeassistant/data_entry_flow.py:133: in async_init
    result = await self._async_handle_step(
homeassistant/data_entry_flow.py:216: in _async_handle_step
    result: Dict = await getattr(flow, method)(user_input)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
self = <homeassistant.components.flunearyou.config_flow.FluNearYouFlowHandler object at 0xffff50e2fb20>
user_input = {'latitude': '51.528308', 'longitude': '-0.3817765'}
    async def async_step_user(self, user_input=None):
        """Handle the start of the config flow."""
        if not user_input:
            return self.async_show_form(step_id="user", data_schema=self.data_schema)
    
        unique_id = f"{user_input[CONF_LATITUDE]}, {user_input[CONF_LONGITUDE]}"
    
        await self.async_set_unique_id(unique_id)
        self._abort_if_unique_id_configured()
    
        websession = aiohttp_client.async_get_clientsession(self.hass)
>       client = Client(websession)
E       TypeError: __init__() takes 1 positional argument but 2 were given
homeassistant/components/flunearyou/config_flow.py:44: TypeError
```
```
__________________________ test_general_error[pyloop] __________________________
[gw15] linux -- Python 3.8.8 /nix/store/qc8pkj3ypmgs1izgq70z7p9vbzanxxbc-python3-3.8.8/bin/python3.8
hass = <homeassistant.core.HomeAssistant object at 0xffff50ca42e0>
    async def test_general_error(hass):
        """Test that an error is shown on a library error."""
        conf = {CONF_LATITUDE: "51.528308", CONF_LONGITUDE: "-0.3817765"}
    
        with patch(
            "pyflunearyou.cdc.CdcReport.status_by_coordinates",
            side_effect=FluNearYouError,
        ):
>           result = await hass.config_entries.flow.async_init(
                DOMAIN, context={"source": SOURCE_USER}, data=conf
            )
tests/components/flunearyou/test_config_flow.py:38: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
homeassistant/data_entry_flow.py:133: in async_init
    result = await self._async_handle_step(
homeassistant/data_entry_flow.py:216: in _async_handle_step
    result: Dict = await getattr(flow, method)(user_input)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
self = <homeassistant.components.flunearyou.config_flow.FluNearYouFlowHandler object at 0xffff50c90100>
user_input = {'latitude': '51.528308', 'longitude': '-0.3817765'}
    async def async_step_user(self, user_input=None):
        """Handle the start of the config flow."""
        if not user_input:
            return self.async_show_form(step_id="user", data_schema=self.data_schema)
    
        unique_id = f"{user_input[CONF_LATITUDE]}, {user_input[CONF_LONGITUDE]}"
    
        await self.async_set_unique_id(unique_id)
        self._abort_if_unique_id_configured()
    
        websession = aiohttp_client.async_get_clientsession(self.hass)
>       client = Client(websession)
E       TypeError: __init__() takes 1 positional argument but 2 were given
homeassistant/components/flunearyou/config_flow.py:44: TypeError
```
