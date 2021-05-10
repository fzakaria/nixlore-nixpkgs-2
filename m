From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 2021.5.1 -> 2021.5.2
Date: Mon, 10 May 2021 23:29:53 +0000
Message-ID: <122503.c837494039@nixpkgs.nixlore.dev>
In-Reply-To: <122503@nixpkgs.nixlore.dev>
References: <122503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122503#issuecomment-837494039
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```pytb
________________ test_bad_indexed_sensor_state_via_mqtt[pyloop] ________________
[gw14] linux -- Python 3.8.9 /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python3.8

hass = <homeassistant.core.HomeAssistant object at 0x7ffdd41fad60>
mqtt_mock = <MagicMock id='140728066697392'>, setup_tasmota = None

    async def test_bad_indexed_sensor_state_via_mqtt(hass, mqtt_mock, setup_tasmota):
        """Test state update via MQTT where sensor is not matching configuration."""
        config = copy.deepcopy(DEFAULT_CONFIG)
        sensor_config = copy.deepcopy(BAD_INDEXED_SENSOR_CONFIG_3)
        mac = config["mac"]

        async_fire_mqtt_message(
            hass,
            f"{DEFAULT_PREFIX}/{mac}/config",
            json.dumps(config),
        )
        await hass.async_block_till_done()
        async_fire_mqtt_message(
            hass,
            f"{DEFAULT_PREFIX}/{mac}/sensors",
            json.dumps(sensor_config),
        )
        await hass.async_block_till_done()

        state = hass.states.get("sensor.tasmota_energy_apparentpower_0")
        assert state.state == "unavailable"
        assert not state.attributes.get(ATTR_ASSUMED_STATE)
        state = hass.states.get("sensor.tasmota_energy_apparentpower_1")
        assert state.state == "unavailable"
        assert not state.attributes.get(ATTR_ASSUMED_STATE)
        state = hass.states.get("sensor.tasmota_energy_apparentpower_2")
        assert state.state == "unavailable"
        assert not state.attributes.get(ATTR_ASSUMED_STATE)

        async_fire_mqtt_message(hass, "tasmota_49A3BC/tele/LWT", "Online")
        state = hass.states.get("sensor.tasmota_energy_apparentpower_0")
        assert state.state == STATE_UNKNOWN
        assert not state.attributes.get(ATTR_ASSUMED_STATE)
        state = hass.states.get("sensor.tasmota_energy_apparentpower_1")
        assert state.state == STATE_UNKNOWN
        assert not state.attributes.get(ATTR_ASSUMED_STATE)
        state = hass.states.get("sensor.tasmota_energy_apparentpower_2")
        assert state.state == STATE_UNKNOWN
        assert not state.attributes.get(ATTR_ASSUMED_STATE)

        # Test periodic state update
        async_fire_mqtt_message(
            hass, "tasmota_49A3BC/tele/SENSOR", '{"ENERGY":{"ApparentPower":[1.2,3.4,5.6]}}'
        )
        state = hass.states.get("sensor.tasmota_energy_apparentpower_0")
        assert state.state == "1.2"
        state = hass.states.get("sensor.tasmota_energy_apparentpower_1")
        assert state.state == "3.4"
        state = hass.states.get("sensor.tasmota_energy_apparentpower_2")
        assert state.state == "5.6"

        # Test periodic state update with too few values
>       async_fire_mqtt_message(
            hass, "tasmota_49A3BC/tele/SENSOR", '{"ENERGY":{"ApparentPower":[7.8,9.0]}}'
        )

tests/components/tasmota/test_sensor.py:288:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/common.py:357: in async_fire_mqtt_message
    hass.data["mqtt"]._mqtt_handle_message(msg)
/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/unittest/mock.py:1081: in __call__
    return self._mock_call(*args, **kwargs)
/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/unittest/mock.py:1085: in _mock_call
    return self._execute_mock_call(*args, **kwargs)
/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/unittest/mock.py:1155: in _execute_mock_call
    return self._mock_wraps(*args, **kwargs)
homeassistant/components/mqtt/__init__.py:897: in _mqtt_handle_message
    self.hass.async_run_hass_job(
homeassistant/core.py:424: in async_run_hass_job
    hassjob.target(*args)
homeassistant/util/logging.py:154: in wrapper
    log_exception(format_err, *args)
homeassistant/util/logging.py:152: in wrapper
    func(*args)
/nix/store/5x8d3hsaw5njd3vlb6pl2q0gpr6sl2cx-python3.8-hatasmota-0.2.11/lib/python3.8/site-packages/hatasmota/sensor.py:260: in state_message_received
    state = get_value_by_path(msg.payload, self._cfg.value_path)
/nix/store/5x8d3hsaw5njd3vlb6pl2q0gpr6sl2cx-python3.8-hatasmota-0.2.11/lib/python3.8/site-packages/hatasmota/utils.py:167: in get_value_by_path
    return get_by_path(status, path)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

root = {'ENERGY': {'ApparentPower': [7.8, 9.0]}}
items = ['ENERGY', 'ApparentPower', 2]

    def get_by_path(root, items):
        """Access a nested object in root by item sequence."""
>       return reduce(operator.getitem, items, root)
E       IndexError: list index out of range

/nix/store/5x8d3hsaw5njd3vlb6pl2q0gpr6sl2cx-python3.8-hatasmota-0.2.11/lib/python3.8/site-packages/hatasmota/utils.py:36: IndexError
```
Retesting with #122389.
