From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.homematicip: 1.0.0 -> 1.0.1
Date: Fri, 11 Jun 2021 22:38:35 +0000
Message-ID: <125574.c859942468@nixpkgs.nixlore.dev>
In-Reply-To: <125574@nixpkgs.nixlore.dev>
References: <125574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125574#issuecomment-859942468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED tests/components/homematicip_cloud/test_alarm_control_panel.py::test_hmip_alarm_control_panel[pyloop]
FAILED tests/components/homematicip_cloud/test_device.py::test_hmip_load_all_supported_devices[pyloop]
FAILED tests/components/homematicip_cloud/test_binary_sensor.py::test_hmip_security_zone_sensor_group[pyloop]
```
```
_________________ test_hmip_security_zone_sensor_group[pyloop] _________________
[gw20] linux -- Python 3.8.9 /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8

hass = <homeassistant.core.HomeAssistant object at 0x7ffdcbdc40a0>
default_mock_hap_factory = <tests.components.homematicip_cloud.helper.HomeFactory object at 0x7ffdcb6f6e20>

    async def test_hmip_security_zone_sensor_group(hass, default_mock_hap_factory):
        """Test HomematicipSecurityZoneSensorGroup."""
        entity_id = "binary_sensor.internal_securityzone"
        entity_name = "INTERNAL SecurityZone"
        device_model = "HmIP-SecurityZone"
        mock_hap = await default_mock_hap_factory.async_get_mock_hap(
            test_groups=["INTERNAL"]
        )

>       ha_state, hmip_device = get_and_check_entity_basics(
            hass, mock_hap, entity_id, entity_name, device_model
        )

default_mock_hap_factory = <tests.components.homematicip_cloud.helper.HomeFactory object at 0x7ffdcb6f6e20>
device_model = 'HmIP-SecurityZone'
entity_id  = 'binary_sensor.internal_securityzone'
entity_name = 'INTERNAL SecurityZone'
hass       = <homeassistant.core.HomeAssistant object at 0x7ffdcbdc40a0>
mock_hap   = <homeassistant.components.homematicip_cloud.hap.HomematicipHAP object at 0x7ffdcbd4e460>

tests/components/homematicip_cloud/test_binary_sensor.py:445:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

hass = <homeassistant.core.HomeAssistant object at 0x7ffdcbdc40a0>
mock_hap = <homeassistant.components.homematicip_cloud.hap.HomematicipHAP object at 0x7ffdcbd4e460>
entity_id = 'binary_sensor.internal_securityzone'
entity_name = 'INTERNAL SecurityZone', device_model = 'HmIP-SecurityZone'

    def get_and_check_entity_basics(hass, mock_hap, entity_id, entity_name, device_model):
        """Get and test basic device."""
        ha_state = hass.states.get(entity_id)
>       assert ha_state is not None
E       AssertionError

device_model = 'HmIP-SecurityZone'
entity_id  = 'binary_sensor.internal_securityzone'
entity_name = 'INTERNAL SecurityZone'
ha_state   = None
hass       = <homeassistant.core.HomeAssistant object at 0x7ffdcbdc40a0>
mock_hap   = <homeassistant.components.homematicip_cloud.hap.HomematicipHAP object at 0x7ffdcbd4e460>

tests/components/homematicip_cloud/helper.py:37: AssertionError
```
```
_________________ test_hmip_load_all_supported_devices[pyloop] _________________
[gw14] linux -- Python 3.8.9 /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8

hass = <homeassistant.core.HomeAssistant object at 0x7ffdc97eb070>
default_mock_hap_factory = <tests.components.homematicip_cloud.helper.HomeFactory object at 0x7ffdc97e5a90>

    async def test_hmip_load_all_supported_devices(hass, default_mock_hap_factory):
        """Ensure that all supported devices could be loaded."""
        mock_hap = await default_mock_hap_factory.async_get_mock_hap(
            test_devices=None, test_groups=None
        )

>       assert len(mock_hap.hmip_device_by_entity_id) == 253
E       AssertionError: assert 251 == 253
E        +  where 251 = len({'binary_sensor.alarm_melder_battery': <Mock spec='AsyncRemoteControl8Module' id='140727982208912'>, 'binary_sensor.al...d='140727982210352'>, 'binary_sensor.aussen_kuche': <Mock spec='AsyncMotionDetectorOutdoor' id='140727982210544'>, ...})
E        +    where {'binary_sensor.alarm_melder_battery': <Mock spec='AsyncRemoteControl8Module' id='140727982208912'>, 'binary_sensor.al...d='140727982210352'>, 'binary_sensor.aussen_kuche': <Mock spec='AsyncMotionDetectorOutdoor' id='140727982210544'>, ...} = <homeassistant.components.homematicip_cloud.hap.HomematicipHAP object at 0x7ffdc9602f10>.hmip_device_by_entity_id

default_mock_hap_factory = <tests.components.homematicip_cloud.helper.HomeFactory object at 0x7ffdc97e5a90>
hass       = <homeassistant.core.HomeAssistant object at 0x7ffdc97eb070>
mock_hap   = <homeassistant.components.homematicip_cloud.hap.HomematicipHAP object at 0x7ffdc9602f10>

tests/components/homematicip_cloud/test_device.py:25: AssertionError
```
```
____________________ test_hmip_alarm_control_panel[pyloop] _____________________
[gw6] linux -- Python 3.8.9 /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8

hass = <homeassistant.core.HomeAssistant object at 0x7ffdde726c70>
default_mock_hap_factory = <tests.components.homematicip_cloud.helper.HomeFactory object at 0x7ffdc75fdbe0>

    async def test_hmip_alarm_control_panel(hass, default_mock_hap_factory):
        """Test HomematicipAlarmControlPanel."""
        entity_id = "alarm_control_panel.hmip_alarm_control_panel"
        entity_name = "HmIP Alarm Control Panel"
        device_model = None
        mock_hap = await default_mock_hap_factory.async_get_mock_hap(
            test_groups=["EXTERNAL", "INTERNAL"]
        )

        ha_state, hmip_device = get_and_check_entity_basics(
            hass, mock_hap, entity_id, entity_name, device_model
        )

        assert ha_state.state == "disarmed"
        assert not hmip_device

        home = mock_hap.home

        await hass.services.async_call(
            "alarm_control_panel", "alarm_arm_away", {"entity_id": entity_id}, blocking=True
        )
        assert home.mock_calls[-1][0] == "set_security_zones_activation"
        assert home.mock_calls[-1][1] == (True, True)
        await _async_manipulate_security_zones(
            hass, home, internal_active=True, external_active=True
        )
>       assert hass.states.get(entity_id).state is STATE_ALARM_ARMED_AWAY
E       AssertionError: assert 'disarmed' is 'armed_away'
E        +  where 'disarmed' = <state alarm_control_panel.hmip_alarm_control_panel=disarmed; code_format=None, changed_by=None, code_arm_required=True, friendly_name=HmIP Alarm Control Panel, supported_features=3 @ 2021-06-11T22:30:38.777069+00:00>.state
E        +    where <state alarm_control_panel.hmip_alarm_control_panel=disarmed; code_format=None, changed_by=None, code_arm_required=True, friendly_name=HmIP Alarm Control Panel, supported_features=3 @ 2021-06-11T22:30:38.777069+00:00> = <bound method StateMachine.get of <homeassistant.core.StateMachine object at 0x7ffdde726610>>('alarm_control_panel.hmip_alarm_control_panel')
E        +      where <bound method StateMachine.get of <homeassistant.core.StateMachine object at 0x7ffdde726610>> = <homeassistant.core.StateMachine object at 0x7ffdde726610>.get
E        +        where <homeassistant.core.StateMachine object at 0x7ffdde726610> = <homeassistant.core.HomeAssistant object at 0x7ffdde726c70>.states

default_mock_hap_factory = <tests.components.homematicip_cloud.helper.HomeFactory object at 0x7ffdc75fdbe0>
device_model = None
entity_id  = 'alarm_control_panel.hmip_alarm_control_panel'
entity_name = 'HmIP Alarm Control Panel'
ha_state   = <state alarm_control_panel.hmip_alarm_control_panel=disarmed; code_format=None, changed_by=None, code_arm_required=True, friendly_name=HmIP Alarm Control Panel, supported_features=3 @ 2021-06-11T22:30:38.777069+00:00>
hass       = <homeassistant.core.HomeAssistant object at 0x7ffdde726c70>
hmip_device = None
home       = <Mock spec='AsyncHome' id='140728335799872'>
mock_hap   = <homeassistant.components.homematicip_cloud.hap.HomematicipHAP object at 0x7ffdc75a9370>

```
