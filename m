From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatasmota: 0.2.14 -> 0.2.19
Date: Fri, 11 Jun 2021 22:39:31 +0000
Message-ID: <126250.c859942692@nixpkgs.nixlore.dev>
In-Reply-To: <126250@nixpkgs.nixlore.dev>
References: <126250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126250#issuecomment-859942692
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED tests/components/tasmota/test_light.py::test_sending_mqtt_commands_rgbw_legacy[pyloop]
FAILED tests/components/tasmota/test_light.py::test_sending_mqtt_commands_rgbw[pyloop]
```
```
___________________ test_sending_mqtt_commands_rgbw[pyloop] ____________________
[gw16] linux -- Python 3.8.9 /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8

__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
args = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs = {}, __tracebackhide__ = True
msg = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)\nAct...ta_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"
__mock_self = <MagicMock name='mock.async_publish' id='140727975302624'>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
actual_kwargs = {}
introspection = "\nArgs:\nassert ('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"
@py_assert2 = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
@py_assert1 = None
@py_format4 = "('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)\n~At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n~Use -v to get the full diff"

    def assert_wrapper(
        __wrapped_mock_method__: Callable[..., Any], *args: Any, **kwargs: Any
    ) -> None:
        __tracebackhide__ = True
        try:
>           __wrapped_mock_method__(*args, **kwargs)

__mock_self = <MagicMock name='mock.async_publish' id='140727975302624'>
__tracebackhide__ = True
__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
actual_kwargs = {}
args       = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
introspection = "\nArgs:\nassert ('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"
kwargs     = {}
msg        = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)\nAct...ta_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:392:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <MagicMock name='mock.async_publish' id='140727975302624'>
args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs = {}
expected = (('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False), {})
actual = call('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
_error_message = <function NonCallableMock.assert_called_with.<locals>._error_message at 0x7ffdc8fde820>
cause = None

    def assert_called_with(self, /, *args, **kwargs):
        """assert that the last call was made with the specified arguments.

        Raises an AssertionError if the args and keyword args passed in are
        different to the last call to the mock."""
        if self.call_args is None:
            expected = self._format_mock_call_signature(args, kwargs)
            actual = 'not called.'
            error_message = ('expected call not found.\nExpected: %s\nActual: %s'
                    % (expected, actual))
            raise AssertionError(error_message)

        def _error_message():
            msg = self._format_mock_failure_message(args, kwargs)
            return msg
        expected = self._call_matcher((args, kwargs))
        actual = self._call_matcher(self.call_args)
        if expected != actual:
            cause = expected if isinstance(expected, Exception) else None
>           raise AssertionError(_error_message()) from cause
E           AssertionError: expected call not found.
E           Expected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
E           Actual: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)

_error_message = <function NonCallableMock.assert_called_with.<locals>._error_message at 0x7ffdc8fde820>
actual     = call('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
args       = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
cause      = None
expected   = (('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False), {})
kwargs     = {}
self       = <MagicMock name='mock.async_publish' id='140727975302624'>

/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py:913: AssertionError

During handling of the above exception, another exception occurred:

__wrapped_mock_method__ = <function NonCallableMock.assert_called_once_with at 0x7ffff6295040>
args = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs = {}, __tracebackhide__ = True
msg = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)\nAct...ta_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"

    def assert_wrapper(
        __wrapped_mock_method__: Callable[..., Any], *args: Any, **kwargs: Any
    ) -> None:
        __tracebackhide__ = True
        try:
>           __wrapped_mock_method__(*args, **kwargs)

__tracebackhide__ = True
__wrapped_mock_method__ = <function NonCallableMock.assert_called_once_with at 0x7ffff6295040>
args       = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs     = {}
msg        = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)\nAct...ta_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:392:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <MagicMock name='mock.async_publish' id='140727975302624'>
args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs = {}

    def assert_called_once_with(self, /, *args, **kwargs):
        """assert that the mock was called exactly once and that that call was
        with the specified arguments."""
        if not self.call_count == 1:
            msg = ("Expected '%s' to be called once. Called %s times.%s"
                   % (self._mock_name or 'mock',
                      self.call_count,
                      self._calls_repr()))
            raise AssertionError(msg)
>       return self.assert_called_with(*args, **kwargs)

args       = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs     = {}
self       = <MagicMock name='mock.async_publish' id='140727975302624'>

/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py:925:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs = {}, __tracebackhide__ = True

    def wrap_assert_called_with(*args: Any, **kwargs: Any) -> None:
        __tracebackhide__ = True
>       assert_wrapper(_mock_module_originals["assert_called_with"], *args, **kwargs)

__tracebackhide__ = True
args       = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs     = {}

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:425:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
args = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
kwargs = {}, __tracebackhide__ = True
msg = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)\nAct...ta_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"
__mock_self = <MagicMock name='mock.async_publish' id='140727975302624'>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
actual_kwargs = {}
introspection = "\nArgs:\nassert ('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"
@py_assert2 = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
@py_assert1 = None
@py_format4 = "('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)\n~At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n~Use -v to get the full diff"

    def assert_wrapper(
        __wrapped_mock_method__: Callable[..., Any], *args: Any, **kwargs: Any
    ) -> None:
        __tracebackhide__ = True
        try:
            __wrapped_mock_method__(*args, **kwargs)
            return
        except AssertionError as e:
            if getattr(e, "_mock_introspection_applied", 0):
                msg = str(e)
            else:
                __mock_self = args[0]
                msg = str(e)
                if __mock_self.call_args is not None:
                    actual_args, actual_kwargs = __mock_self.call_args
                    introspection = ""
                    try:
                        assert actual_args == args[1:]
                    except AssertionError as e_args:
                        introspection += "\nArgs:\n" + str(e_args)
                    try:
                        assert actual_kwargs == kwargs
                    except AssertionError as e_kwargs:
                        introspection += "\nKwargs:\n" + str(e_kwargs)
                    if introspection:
                        msg += "\n\npytest introspection follows:\n" + introspection
            e = AssertionError(msg)
            e._mock_introspection_applied = True  # type:ignore[attr-defined]
>           raise e
E           AssertionError: expected call not found.
E           Expected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
E           Actual: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
E
E           pytest introspection follows:
E
E           Args:
E           assert ('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)
E             At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'
E             Use -v to get the full diff

__mock_self = <MagicMock name='mock.async_publish' id='140727975302624'>
__tracebackhide__ = True
__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
actual_kwargs = {}
args       = (<MagicMock name='mock.async_publish' id='140727975302624'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
introspection = "\nArgs:\nassert ('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"
kwargs     = {}
msg        = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)\nAct...ta_49A...75', 0, False)\n  At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'\n  Use -v to get the full diff"

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:415: AssertionError

During handling of the above exception, another exception occurred:

hass = <homeassistant.core.HomeAssistant object at 0x7ffdb3d33670>
mqtt_mock = <MagicMock id='140727977949216'>, setup_tasmota = None

    async def test_sending_mqtt_commands_rgbw(hass, mqtt_mock, setup_tasmota):
        """Test the sending MQTT commands."""
        config = copy.deepcopy(DEFAULT_CONFIG)
        config["rl"][0] = 2
        config["lt_st"] = 4  # 4 channel light (RGBW)
        mac = config["mac"]

        async_fire_mqtt_message(
            hass,
            f"{DEFAULT_PREFIX}/{mac}/config",
            json.dumps(config),
        )
        await hass.async_block_till_done()

        async_fire_mqtt_message(hass, "tasmota_49A3BC/tele/LWT", "Online")
        state = hass.states.get("light.test")
        assert state.state == STATE_OFF
        await hass.async_block_till_done()
        await hass.async_block_till_done()
        mqtt_mock.async_publish.reset_mock()

        # Turn the light on and verify MQTT message is sent
        await common.async_turn_on(hass, "light.test")
        mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog", "NoDelay;Power1 ON", 0, False
        )
        mqtt_mock.async_publish.reset_mock()

        # Tasmota is not optimistic, the state should still be off
        state = hass.states.get("light.test")
        assert state.state == STATE_OFF

        # Turn the light off and verify MQTT message is sent
        await common.async_turn_off(hass, "light.test")
        mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog", "NoDelay;Power1 OFF", 0, False
        )
        mqtt_mock.async_publish.reset_mock()

        # Turn the light on and verify MQTT messages are sent
        await common.async_turn_on(hass, "light.test", brightness=192)
>       mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog", "NoDelay;Dimmer4 75", 0, False
        )
E       AssertionError: expected call not found.
E       Expected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer4 75', 0, False)
E       Actual: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Dimmer 75', 0, False)
E
E       pytest introspection follows:
E
E       Args:
E       assert ('tasmota_49A...75', 0, False) == ('tasmota_49A...75', 0, False)
E         At index 1 diff: 'NoDelay;Dimmer 75' != 'NoDelay;Dimmer4 75'
E         Use -v to get the full diff

config     = {'btn': [0, 0, 0, 0], 'dn': 'Tasmota', 'fn': ['Test', 'Beer', 'Milk', 'Four', None], 'ft': '%topic%/%prefix%/', ...}
hass       = <homeassistant.core.HomeAssistant object at 0x7ffdb3d33670>
mac        = '00000049A3BC'
mqtt_mock  = <MagicMock id='140727977949216'>
setup_tasmota = None
state      = <state light.test=off; effect_list=['None', 'Wake up', 'Cycle up', 'Cycle down', 'Random'], supported_color_modes=['rgb', 'rgbw'], friendly_name=Test, supported_features=36 @ 2021-06-11T22:32:54.137106+00:00>

tests/components/tasmota/test_light.py:1043: AssertionError
```
```
________________ test_sending_mqtt_commands_rgbw_legacy[pyloop] ________________
[gw16] linux -- Python 3.8.9 /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8

__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
args = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs = {}, __tracebackhide__ = True
msg = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50'...ff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"
__mock_self = <MagicMock name='mock.async_publish' id='140727990536512'>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
actual_kwargs = {}
introspection = "\nArgs:\nassert ('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)\n  At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"
@py_assert2 = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
@py_assert1 = None
@py_format4 = "('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)\n~At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n~Use -v to get the full diff"

    def assert_wrapper(
        __wrapped_mock_method__: Callable[..., Any], *args: Any, **kwargs: Any
    ) -> None:
        __tracebackhide__ = True
        try:
>           __wrapped_mock_method__(*args, **kwargs)

__mock_self = <MagicMock name='mock.async_publish' id='140727990536512'>
__tracebackhide__ = True
__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
actual_kwargs = {}
args       = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
introspection = "\nArgs:\nassert ('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)\n  At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"
kwargs     = {}
msg        = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50'...ff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:392:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <MagicMock name='mock.async_publish' id='140727990536512'>
args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs = {}
expected = (('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False), {})
actual = call('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
_error_message = <function NonCallableMock.assert_called_with.<locals>._error_message at 0x7ffdb3d29ca0>
cause = None

    def assert_called_with(self, /, *args, **kwargs):
        """assert that the last call was made with the specified arguments.

        Raises an AssertionError if the args and keyword args passed in are
        different to the last call to the mock."""
        if self.call_args is None:
            expected = self._format_mock_call_signature(args, kwargs)
            actual = 'not called.'
            error_message = ('expected call not found.\nExpected: %s\nActual: %s'
                    % (expected, actual))
            raise AssertionError(error_message)

        def _error_message():
            msg = self._format_mock_failure_message(args, kwargs)
            return msg
        expected = self._call_matcher((args, kwargs))
        actual = self._call_matcher(self.call_args)
        if expected != actual:
            cause = expected if isinstance(expected, Exception) else None
>           raise AssertionError(_error_message()) from cause
E           AssertionError: expected call not found.
E           Expected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
E           Actual: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)

_error_message = <function NonCallableMock.assert_called_with.<locals>._error_message at 0x7ffdb3d29ca0>
actual     = call('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
args       = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
cause      = None
expected   = (('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False), {})
kwargs     = {}
self       = <MagicMock name='mock.async_publish' id='140727990536512'>

/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py:913: AssertionError

During handling of the above exception, another exception occurred:

__wrapped_mock_method__ = <function NonCallableMock.assert_called_once_with at 0x7ffff6295040>
args = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs = {}, __tracebackhide__ = True
msg = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50'...ff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"

    def assert_wrapper(
        __wrapped_mock_method__: Callable[..., Any], *args: Any, **kwargs: Any
    ) -> None:
        __tracebackhide__ = True
        try:
>           __wrapped_mock_method__(*args, **kwargs)

__tracebackhide__ = True
__wrapped_mock_method__ = <function NonCallableMock.assert_called_once_with at 0x7ffff6295040>
args       = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs     = {}
msg        = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50'...ff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:392:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <MagicMock name='mock.async_publish' id='140727990536512'>
args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs = {}

    def assert_called_once_with(self, /, *args, **kwargs):
        """assert that the mock was called exactly once and that that call was
        with the specified arguments."""
        if not self.call_count == 1:
            msg = ("Expected '%s' to be called once. Called %s times.%s"
                   % (self._mock_name or 'mock',
                      self.call_count,
                      self._calls_repr()))
            raise AssertionError(msg)
>       return self.assert_called_with(*args, **kwargs)

args       = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs     = {}
self       = <MagicMock name='mock.async_publish' id='140727990536512'>

/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/unittest/mock.py:925:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs = {}, __tracebackhide__ = True

    def wrap_assert_called_with(*args: Any, **kwargs: Any) -> None:
        __tracebackhide__ = True
>       assert_wrapper(_mock_module_originals["assert_called_with"], *args, **kwargs)

__tracebackhide__ = True
args       = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs     = {}

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:425:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
args = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
kwargs = {}, __tracebackhide__ = True
msg = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50'...ff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"
__mock_self = <MagicMock name='mock.async_publish' id='140727990536512'>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
actual_kwargs = {}
introspection = "\nArgs:\nassert ('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)\n  At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"
@py_assert2 = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
@py_assert1 = None
@py_format4 = "('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)\n~At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n~Use -v to get the full diff"

    def assert_wrapper(
        __wrapped_mock_method__: Callable[..., Any], *args: Any, **kwargs: Any
    ) -> None:
        __tracebackhide__ = True
        try:
            __wrapped_mock_method__(*args, **kwargs)
            return
        except AssertionError as e:
            if getattr(e, "_mock_introspection_applied", 0):
                msg = str(e)
            else:
                __mock_self = args[0]
                msg = str(e)
                if __mock_self.call_args is not None:
                    actual_args, actual_kwargs = __mock_self.call_args
                    introspection = ""
                    try:
                        assert actual_args == args[1:]
                    except AssertionError as e_args:
                        introspection += "\nArgs:\n" + str(e_args)
                    try:
                        assert actual_kwargs == kwargs
                    except AssertionError as e_kwargs:
                        introspection += "\nKwargs:\n" + str(e_kwargs)
                    if introspection:
                        msg += "\n\npytest introspection follows:\n" + introspection
            e = AssertionError(msg)
            e._mock_introspection_applied = True  # type:ignore[attr-defined]
>           raise e
E           AssertionError: expected call not found.
E           Expected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
E           Actual: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
E
E           pytest introspection follows:
E
E           Args:
E           assert ('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)
E             At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'
E             Use -v to get the full diff

__mock_self = <MagicMock name='mock.async_publish' id='140727990536512'>
__tracebackhide__ = True
__wrapped_mock_method__ = <function NonCallableMock.assert_called_with at 0x7ffff62bdf70>
actual_args = ('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
actual_kwargs = {}
args       = (<MagicMock name='mock.async_publish' id='140727990536512'>, 'tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
introspection = "\nArgs:\nassert ('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)\n  At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"
kwargs     = {}
msg        = "expected call not found.\nExpected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50'...ff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'\n  Use -v to get the full diff"

/nix/store/8hspj2jlm4mh5ajf4xss9nr7yglvl3ls-python3.8-pytest-mock-3.5.1/lib/python3.8/site-packages/pytest_mock/plugin.py:415: AssertionError

During handling of the above exception, another exception occurred:

hass = <homeassistant.core.HomeAssistant object at 0x7ffdc9056ca0>
mqtt_mock = <MagicMock id='140727620272432'>, setup_tasmota = None

    async def test_sending_mqtt_commands_rgbw_legacy(hass, mqtt_mock, setup_tasmota):
        """Test the sending MQTT commands."""
        config = copy.deepcopy(DEFAULT_CONFIG)
        config["sw"] = "9.4.0.3"  # RGBW support was added in 9.4.0.4
        config["rl"][0] = 2
        config["lt_st"] = 4  # 4 channel light (RGBW)
        mac = config["mac"]

        async_fire_mqtt_message(
            hass,
            f"{DEFAULT_PREFIX}/{mac}/config",
            json.dumps(config),
        )
        await hass.async_block_till_done()

        async_fire_mqtt_message(hass, "tasmota_49A3BC/tele/LWT", "Online")
        state = hass.states.get("light.test")
        assert state.state == STATE_OFF
        await hass.async_block_till_done()
        await hass.async_block_till_done()
        mqtt_mock.async_publish.reset_mock()

        # Turn the light on and verify MQTT message is sent
        await common.async_turn_on(hass, "light.test")
        mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog", "NoDelay;Power1 ON", 0, False
        )
        mqtt_mock.async_publish.reset_mock()

        # Tasmota is not optimistic, the state should still be off
        state = hass.states.get("light.test")
        assert state.state == STATE_OFF

        # Turn the light off and verify MQTT message is sent
        await common.async_turn_off(hass, "light.test")
        mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog", "NoDelay;Power1 OFF", 0, False
        )
        mqtt_mock.async_publish.reset_mock()

        # Turn the light on and verify MQTT messages are sent
        await common.async_turn_on(hass, "light.test", brightness=192)
        mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog", "NoDelay;Dimmer 75", 0, False
        )
        mqtt_mock.async_publish.reset_mock()

        # Set color when setting color
        await common.async_turn_on(hass, "light.test", rgb_color=[128, 64, 32])
        mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog",
            "NoDelay;Power1 ON;NoDelay;Color2 128,64,32",
            0,
            False,
        )
        mqtt_mock.async_publish.reset_mock()

        # Set color when setting white is off
        await common.async_turn_on(hass, "light.test", rgbw_color=[128, 64, 32, 0])
        mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog",
            "NoDelay;Power1 ON;NoDelay;Color2 128,64,32",
            0,
            False,
        )
        mqtt_mock.async_publish.reset_mock()

        # Set white when white is on
        await common.async_turn_on(hass, "light.test", rgbw_color=[16, 64, 32, 128])
>       mqtt_mock.async_publish.assert_called_once_with(
            "tasmota_49A3BC/cmnd/Backlog",
            "NoDelay;Power1 ON;NoDelay;White 50",
            0,
            False,
        )
E       AssertionError: expected call not found.
E       Expected: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;White 50', 0, False)
E       Actual: async_publish('tasmota_49A3BC/cmnd/Backlog', 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32', 0, False)
E
E       pytest introspection follows:
E
E       Args:
E       assert ('tasmota_49A...32', 0, False) == ('tasmota_49A...50', 0, False)
E         At index 1 diff: 'NoDelay;Power1 ON;NoDelay;Color2 16,64,32' != 'NoDelay;Power1 ON;NoDelay;White 50'
E         Use -v to get the full diff

config     = {'btn': [0, 0, 0, 0], 'dn': 'Tasmota', 'fn': ['Test', 'Beer', 'Milk', 'Four', None], 'ft': '%topic%/%prefix%/', ...}
hass       = <homeassistant.core.HomeAssistant object at 0x7ffdc9056ca0>
mac        = '00000049A3BC'
mqtt_mock  = <MagicMock id='140727620272432'>
setup_tasmota = None
state      = <state light.test=off; effect_list=['None', 'Wake up', 'Cycle up', 'Cycle down', 'Random'], supported_color_modes=['rgb', 'rgbw'], friendly_name=Test, supported_features=36 @ 2021-06-11T22:32:53.140536+00:00>

tests/components/tasmota/test_light.py:974: AssertionError

```
