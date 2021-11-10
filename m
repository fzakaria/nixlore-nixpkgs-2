From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.11.0 -> 2021.11.2
Date: Wed, 10 Nov 2021 23:42:54 +0000
Message-ID: <144801.c965845749@nixpkgs.nixlore.dev>
In-Reply-To: <144801@nixpkgs.nixlore.dev>
References: <144801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144801#issuecomment-965845749
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`total-connect-client-2021.11.2` should be for [2021.11.2](https://github.com/home-assistant/core/releases/tag/2021.11.2).

With `home-assistant-2021.11.2` I only get one failure locally:
```bash
___________ test_invalid_attribute_template[pyloop-config0-1-sensor] ___________
[gw3] linux -- Python 3.9.6 /nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3.9

hass = <homeassistant.core.HomeAssistant object at 0x7fff9cf7f700>
caplog = <_pytest.logging.LogCaptureFixture object at 0x7fff8623cee0>
start_ha = None
caplog_setup_text = 'DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector\nDEBUG    tests.common:common.py:850 Configurati...iables=None, rate_limit=None)] listens for {\'all\': True, \'entities\': set(), \'domains\': set(), \'time\': False}\n'

    @pytest.mark.parametrize("count,domain", [(1, sensor.DOMAIN)])
    @pytest.mark.parametrize(
        "config",
        [
            {
                "sensor": {
                    "platform": "template",
                    "sensors": {
                        "invalid_template": {
                            "value_template": "{{ states.sensor.test_sensor.state }}",
                            "attribute_templates": {
                                "test_attribute": "{{ states.sensor.unknown.attributes.picture }}"
                            },
                        }
                    },
                },
            },
        ],
    )
    async def test_invalid_attribute_template(hass, caplog, start_ha, caplog_setup_text):
        """Test that errors are logged if rendering template fails."""
        hass.states.async_set("sensor.test_sensor", "startup")
        await hass.async_block_till_done()
        assert len(hass.states.async_all()) == 2

        hass.bus.async_fire(EVENT_HOMEASSISTANT_START)
        await hass.async_block_till_done()
        await hass.helpers.entity_component.async_update_entity("sensor.invalid_template")
        assert "TemplateError" in caplog_setup_text
>       assert "test_attribute" in caplog.text
E       AssertionError: assert 'test_attribute' in 'DEBUG    homeassistant.helpers.event:event.py:908 Template update {{ states.sensor.test_sensor.state }} triggered by ...iables=None, rate_limit=None)] listens for {\'all\': True, \'entities\': set(), \'domains\': set(), \'time\': False}\n'
E        +  where 'DEBUG    homeassistant.helpers.event:event.py:908 Template update {{ states.sensor.test_sensor.state }} triggered by ...iables=None, rate_limit=None)] listens for {\'all\': True, \'entities\': set(), \'domains\': set(), \'time\': False}\n' = <_pytest.logging.LogCaptureFixture object at 0x7fff8623cee0>.text

caplog     = <_pytest.logging.LogCaptureFixture object at 0x7fff8623cee0>
caplog_setup_text = 'DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector\nDEBUG    tests.common:common.py:850 Configurati...iables=None, rate_limit=None)] listens for {\'all\': True, \'entities\': set(), \'domains\': set(), \'time\': False}\n'
hass       = <homeassistant.core.HomeAssistant object at 0x7fff9cf7f700>
start_ha   = None

tests/components/template/test_sensor.py:412: AssertionError

```
