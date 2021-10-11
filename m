From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2021.10.2 -> 2021.10.4
Date: Mon, 11 Oct 2021 14:45:25 +0000
Message-ID: <141263.c940096491@nixpkgs.nixlore.dev>
In-Reply-To: <141263@nixpkgs.nixlore.dev>
References: <141263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141263#issuecomment-940096491
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is icky with the pyhaversion upgrade.
```
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-docker-container-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-hassio-supervisor-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-container-container-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-haio-haio-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-pypi-pypi-latest_version]
FAILED tests/components/version/test_sensor.py::test_version_source[pyloop-supervisor-supervisor-latest_version]
```
```
_________ test_version_source[pyloop-docker-container-latest_version] __________
[gw8] linux -- Python 3.9.6 /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9

hass = <homeassistant.core.HomeAssistant object at 0x7fff5c0e6790>
source = 'docker', target_source = <HaVersionSource.CONTAINER: 'container'>
name = 'latest_version'

    @pytest.mark.parametrize(
        "source,target_source,name",
        (
            (
                ("local", HaVersionSource.LOCAL, "current_version"),
                ("docker", HaVersionSource.CONTAINER, "latest_version"),
                ("hassio", HaVersionSource.SUPERVISOR, "latest_version"),
            )
            + tuple(
                (source, HaVersionSource(source), "latest_version")
                for source in HA_VERSION_SOURCES
                if source != HaVersionSource.LOCAL
            )
        ),
    )
    async def test_version_source(hass, source, target_source, name):
        """Test the Version sensor with different sources."""
        config = {
            "sensor": {"platform": "version", "source": source, "image": "qemux86-64"}
        }

        with patch("homeassistant.components.version.sensor.HaVersion.get_version"), patch(
            "homeassistant.components.version.sensor.HaVersion.version", MOCK_VERSION
        ):
            assert await async_setup_component(hass, "sensor", config)
            await hass.async_block_till_done()

        state = hass.states.get(f"sensor.{name}")
        assert state
>       assert state.attributes["source"] == target_source
E       AssertionError: assert <HaVersionSou...OCAL: 'local'> == <HaVersionSou...: 'container'>
E         - container
E         + local

config     = {'sensor': {'image': 'qemux86-64', 'platform': 'version', 'source': 'docker'}}
hass       = <homeassistant.core.HomeAssistant object at 0x7fff5c0e6790>
name       = 'latest_version'
source     = 'docker'
state      = <state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:17.326752+00:00>
target_source = <HaVersionSource.CONTAINER: 'container'>

tests/components/version/test_sensor.py:46: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.components.sensor:Setting up sensor.version
DEBUG:homeassistant.core:Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG:homeassistant.core:Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:17.326752+00:00>>
------------------------------ Captured log call -------------------------------
INFO     homeassistant.setup:setup.py:223 Setting up sensor
INFO     homeassistant.setup:setup.py:271 Setup of domain sensor took 0.0 seconds
INFO     homeassistant.components.sensor:entity_platform.py:235 Setting up sensor.version
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:17.326752+00:00>>
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_stop[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_final_write[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_close[L]>
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_stop[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_final_write[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_close[L]>
_________ test_version_source[pyloop-hassio-supervisor-latest_version] _________
[gw8] linux -- Python 3.9.6 /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9

hass = <homeassistant.core.HomeAssistant object at 0x7fff4e79ebe0>
source = 'hassio', target_source = <HaVersionSource.SUPERVISOR: 'supervisor'>
name = 'latest_version'

    @pytest.mark.parametrize(
        "source,target_source,name",
        (
            (
                ("local", HaVersionSource.LOCAL, "current_version"),
                ("docker", HaVersionSource.CONTAINER, "latest_version"),
                ("hassio", HaVersionSource.SUPERVISOR, "latest_version"),
            )
            + tuple(
                (source, HaVersionSource(source), "latest_version")
                for source in HA_VERSION_SOURCES
                if source != HaVersionSource.LOCAL
            )
        ),
    )
    async def test_version_source(hass, source, target_source, name):
        """Test the Version sensor with different sources."""
        config = {
            "sensor": {"platform": "version", "source": source, "image": "qemux86-64"}
        }

        with patch("homeassistant.components.version.sensor.HaVersion.get_version"), patch(
            "homeassistant.components.version.sensor.HaVersion.version", MOCK_VERSION
        ):
            assert await async_setup_component(hass, "sensor", config)
            await hass.async_block_till_done()

        state = hass.states.get(f"sensor.{name}")
        assert state
>       assert state.attributes["source"] == target_source
E       AssertionError: assert <HaVersionSou...OCAL: 'local'> == <HaVersionSou... 'supervisor'>
E         - supervisor
E         + local

config     = {'sensor': {'image': 'qemux86-64', 'platform': 'version', 'source': 'hassio'}}
hass       = <homeassistant.core.HomeAssistant object at 0x7fff4e79ebe0>
name       = 'latest_version'
source     = 'hassio'
state      = <state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:18.439826+00:00>
target_source = <HaVersionSource.SUPERVISOR: 'supervisor'>

tests/components/version/test_sensor.py:46: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.components.sensor:Setting up sensor.version
DEBUG:homeassistant.core:Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG:homeassistant.core:Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:18.439826+00:00>>
------------------------------ Captured log call -------------------------------
INFO     homeassistant.setup:setup.py:223 Setting up sensor
INFO     homeassistant.setup:setup.py:271 Setup of domain sensor took 0.0 seconds
INFO     homeassistant.components.sensor:entity_platform.py:235 Setting up sensor.version
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:18.439826+00:00>>
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_stop[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_final_write[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_close[L]>
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_stop[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_final_write[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_close[L]>
________ test_version_source[pyloop-container-container-latest_version] ________
[gw8] linux -- Python 3.9.6 /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9

hass = <homeassistant.core.HomeAssistant object at 0x7fff4e79d130>
source = 'container', target_source = <HaVersionSource.CONTAINER: 'container'>
name = 'latest_version'

    @pytest.mark.parametrize(
        "source,target_source,name",
        (
            (
                ("local", HaVersionSource.LOCAL, "current_version"),
                ("docker", HaVersionSource.CONTAINER, "latest_version"),
                ("hassio", HaVersionSource.SUPERVISOR, "latest_version"),
            )
            + tuple(
                (source, HaVersionSource(source), "latest_version")
                for source in HA_VERSION_SOURCES
                if source != HaVersionSource.LOCAL
            )
        ),
    )
    async def test_version_source(hass, source, target_source, name):
        """Test the Version sensor with different sources."""
        config = {
            "sensor": {"platform": "version", "source": source, "image": "qemux86-64"}
        }

        with patch("homeassistant.components.version.sensor.HaVersion.get_version"), patch(
            "homeassistant.components.version.sensor.HaVersion.version", MOCK_VERSION
        ):
            assert await async_setup_component(hass, "sensor", config)
            await hass.async_block_till_done()

        state = hass.states.get(f"sensor.{name}")
        assert state
>       assert state.attributes["source"] == target_source
E       AssertionError: assert <HaVersionSou...OCAL: 'local'> == <HaVersionSou...: 'container'>
E         - container
E         + local

config     = {'sensor': {'image': 'qemux86-64', 'platform': 'version', 'source': 'container'}}
hass       = <homeassistant.core.HomeAssistant object at 0x7fff4e79d130>
name       = 'latest_version'
source     = 'container'
state      = <state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:19.557068+00:00>
target_source = <HaVersionSource.CONTAINER: 'container'>

tests/components/version/test_sensor.py:46: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.components.sensor:Setting up sensor.version
DEBUG:homeassistant.core:Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG:homeassistant.core:Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:19.557068+00:00>>
------------------------------ Captured log call -------------------------------
INFO     homeassistant.setup:setup.py:223 Setting up sensor
INFO     homeassistant.setup:setup.py:271 Setup of domain sensor took 0.0 seconds
INFO     homeassistant.components.sensor:entity_platform.py:235 Setting up sensor.version
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:19.557068+00:00>>
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_stop[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_final_write[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_close[L]>
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_stop[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_final_write[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_close[L]>
_____________ test_version_source[pyloop-haio-haio-latest_version] _____________
[gw8] linux -- Python 3.9.6 /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9

hass = <homeassistant.core.HomeAssistant object at 0x7fff4efeebe0>
source = 'haio', target_source = <HaVersionSource.HAIO: 'haio'>
name = 'latest_version'

    @pytest.mark.parametrize(
        "source,target_source,name",
        (
            (
                ("local", HaVersionSource.LOCAL, "current_version"),
                ("docker", HaVersionSource.CONTAINER, "latest_version"),
                ("hassio", HaVersionSource.SUPERVISOR, "latest_version"),
            )
            + tuple(
                (source, HaVersionSource(source), "latest_version")
                for source in HA_VERSION_SOURCES
                if source != HaVersionSource.LOCAL
            )
        ),
    )
    async def test_version_source(hass, source, target_source, name):
        """Test the Version sensor with different sources."""
        config = {
            "sensor": {"platform": "version", "source": source, "image": "qemux86-64"}
        }

        with patch("homeassistant.components.version.sensor.HaVersion.get_version"), patch(
            "homeassistant.components.version.sensor.HaVersion.version", MOCK_VERSION
        ):
            assert await async_setup_component(hass, "sensor", config)
            await hass.async_block_till_done()

        state = hass.states.get(f"sensor.{name}")
        assert state
>       assert state.attributes["source"] == target_source
E       AssertionError: assert <HaVersionSou...OCAL: 'local'> == <HaVersionSource.HAIO: 'haio'>
E         - haio
E         + local

config     = {'sensor': {'image': 'qemux86-64', 'platform': 'version', 'source': 'haio'}}
hass       = <homeassistant.core.HomeAssistant object at 0x7fff4efeebe0>
name       = 'latest_version'
source     = 'haio'
state      = <state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:20.698556+00:00>
target_source = <HaVersionSource.HAIO: 'haio'>

tests/components/version/test_sensor.py:46: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.components.sensor:Setting up sensor.version
DEBUG:homeassistant.core:Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG:homeassistant.core:Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:20.698556+00:00>>
------------------------------ Captured log call -------------------------------
INFO     homeassistant.setup:setup.py:223 Setting up sensor
INFO     homeassistant.setup:setup.py:271 Setup of domain sensor took 0.0 seconds
INFO     homeassistant.components.sensor:entity_platform.py:235 Setting up sensor.version
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:20.698556+00:00>>
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_stop[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_final_write[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_close[L]>
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_stop[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_final_write[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_close[L]>
_____________ test_version_source[pyloop-pypi-pypi-latest_version] _____________
[gw8] linux -- Python 3.9.6 /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9

hass = <homeassistant.core.HomeAssistant object at 0x7fff5c39f7f0>
source = 'pypi', target_source = <HaVersionSource.PYPI: 'pypi'>
name = 'latest_version'

    @pytest.mark.parametrize(
        "source,target_source,name",
        (
            (
                ("local", HaVersionSource.LOCAL, "current_version"),
                ("docker", HaVersionSource.CONTAINER, "latest_version"),
                ("hassio", HaVersionSource.SUPERVISOR, "latest_version"),
            )
            + tuple(
                (source, HaVersionSource(source), "latest_version")
                for source in HA_VERSION_SOURCES
                if source != HaVersionSource.LOCAL
            )
        ),
    )
    async def test_version_source(hass, source, target_source, name):
        """Test the Version sensor with different sources."""
        config = {
            "sensor": {"platform": "version", "source": source, "image": "qemux86-64"}
        }

        with patch("homeassistant.components.version.sensor.HaVersion.get_version"), patch(
            "homeassistant.components.version.sensor.HaVersion.version", MOCK_VERSION
        ):
            assert await async_setup_component(hass, "sensor", config)
            await hass.async_block_till_done()

        state = hass.states.get(f"sensor.{name}")
        assert state
>       assert state.attributes["source"] == target_source
E       AssertionError: assert <HaVersionSou...OCAL: 'local'> == <HaVersionSource.PYPI: 'pypi'>
E         - pypi
E         + local

config     = {'sensor': {'image': 'qemux86-64', 'platform': 'version', 'source': 'pypi'}}
hass       = <homeassistant.core.HomeAssistant object at 0x7fff5c39f7f0>
name       = 'latest_version'
source     = 'pypi'
state      = <state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:21.797267+00:00>
target_source = <HaVersionSource.PYPI: 'pypi'>

tests/components/version/test_sensor.py:46: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.components.sensor:Setting up sensor.version
DEBUG:homeassistant.core:Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG:homeassistant.core:Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:21.797267+00:00>>
------------------------------ Captured log call -------------------------------
INFO     homeassistant.setup:setup.py:223 Setting up sensor
INFO     homeassistant.setup:setup.py:271 Setup of domain sensor took 0.0 seconds
INFO     homeassistant.components.sensor:entity_platform.py:235 Setting up sensor.version
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:21.797267+00:00>>
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_stop[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_final_write[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_close[L]>
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_stop[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_final_write[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_close[L]>
_______ test_version_source[pyloop-supervisor-supervisor-latest_version] _______
[gw8] linux -- Python 3.9.6 /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9

hass = <homeassistant.core.HomeAssistant object at 0x7fff4e547160>
source = 'supervisor'
target_source = <HaVersionSource.SUPERVISOR: 'supervisor'>
name = 'latest_version'

    @pytest.mark.parametrize(
        "source,target_source,name",
        (
            (
                ("local", HaVersionSource.LOCAL, "current_version"),
                ("docker", HaVersionSource.CONTAINER, "latest_version"),
                ("hassio", HaVersionSource.SUPERVISOR, "latest_version"),
            )
            + tuple(
                (source, HaVersionSource(source), "latest_version")
                for source in HA_VERSION_SOURCES
                if source != HaVersionSource.LOCAL
            )
        ),
    )
    async def test_version_source(hass, source, target_source, name):
        """Test the Version sensor with different sources."""
        config = {
            "sensor": {"platform": "version", "source": source, "image": "qemux86-64"}
        }

        with patch("homeassistant.components.version.sensor.HaVersion.get_version"), patch(
            "homeassistant.components.version.sensor.HaVersion.version", MOCK_VERSION
        ):
            assert await async_setup_component(hass, "sensor", config)
            await hass.async_block_till_done()

        state = hass.states.get(f"sensor.{name}")
        assert state
>       assert state.attributes["source"] == target_source
E       AssertionError: assert <HaVersionSou...OCAL: 'local'> == <HaVersionSou... 'supervisor'>
E         - supervisor
E         + local

config     = {'sensor': {'image': 'qemux86-64', 'platform': 'version', 'source': 'supervisor'}}
hass       = <homeassistant.core.HomeAssistant object at 0x7fff4e547160>
name       = 'latest_version'
source     = 'supervisor'
state      = <state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:22.905750+00:00>
target_source = <HaVersionSource.SUPERVISOR: 'supervisor'>

tests/components/version/test_sensor.py:46: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.setup:Setting up sensor
INFO:homeassistant.setup:Setup of domain sensor took 0.0 seconds
INFO:homeassistant.components.sensor:Setting up sensor.version
DEBUG:homeassistant.core:Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG:homeassistant.core:Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:22.905750+00:00>>
------------------------------ Captured log call -------------------------------
INFO     homeassistant.setup:setup.py:223 Setting up sensor
INFO     homeassistant.setup:setup.py:271 Setup of domain sensor took 0.0 seconds
INFO     homeassistant.components.sensor:entity_platform.py:235 Setting up sensor.version
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event component_loaded[L]: component=sensor>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event state_changed[L]: entity_id=sensor.latest_version, old_state=None, new_state=<state sensor.latest_version=10.0; source=HaVersionSource.LOCAL, channel=HaVersionChannel.STABLE, friendly_name=Latest Version, icon=mdi:package-up @ 2021-10-11T14:36:22.905750+00:00>>
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_stop[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_final_write[L]>
DEBUG:homeassistant.core:Bus:Handling <Event homeassistant_close[L]>
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_stop[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_final_write[L]>
DEBUG    homeassistant.core:core.py:721 Bus:Handling <Event homeassistant_close[L]>
```
cc @fabaff
