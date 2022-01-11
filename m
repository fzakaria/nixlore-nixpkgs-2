From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2021.12.8 -> 2021.12.9
Date: Tue, 11 Jan 2022 13:47:29 +0000
Message-ID: <154545.c1009980689@nixpkgs.nixlore.dev>
In-Reply-To: <154545@nixpkgs.nixlore.dev>
References: <154545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154545#issuecomment-1009980689
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```python
______________________ test_config_platform_valid[pyloop] ______________________
[gw42] linux -- Python 3.9.9 /nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/bin/python3.9
mock_is_file = None
loop = <_UnixSelectorEventLoop running=False closed=False debug=False>
    def test_config_platform_valid(mock_is_file, loop):
        """Test a valid platform setup."""
        files = {YAML_CONFIG_FILE: BASE_CONFIG + "light:\n  platform: demo"}
        with patch_yaml_files(files):
            res = check_config.check(get_test_config_dir())
            assert res["components"].keys() == {"homeassistant", "light"}
>           assert res["components"]["light"] == [{"platform": "demo"}]
E           AssertionError: assert [] == [{'platform': 'demo'}]
E             Right contains one more item: {'platform': 'demo'}
E             Use -v to get the full diff
files      = {'configuration.yaml': 'homeassistant:\n  name: Home\n  latitude: -26.107361\n  longitude: 28.054500\n  elevation: 1600\n  unit_system: metric\n  time_zone: GMT\n\n\nlight:\n  platform: demo'}
loop       = <_UnixSelectorEventLoop running=False closed=False debug=False>
mock_is_file = None
res        = {'components': HomeAssistantConfig([('homeassistant', OrderedDict([('name', 'Home'), ('latitude', -26.107361), ('longi...- Requirements for recorder not found: ['sqlalchemy==1.4.27']."])]), 'secret_cache': {}, 'secrets': OrderedDict(), ...}
tests/scripts/test_check_config.py:61: AssertionError
```
No idea yet.
