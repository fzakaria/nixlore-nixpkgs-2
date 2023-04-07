From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.w1thermsensor: init at 2.0.0
Date: Fri, 07 Apr 2023 22:10:19 +0000
Message-ID: <225226.c1500688427@nixpkgs.nixlore.dev>
In-Reply-To: <225226@nixpkgs.nixlore.dev>
References: <225226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225226#issuecomment-1500688427
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
w1thermsensor> _________________________ test_repr_protocol[sensors0] _________________________
w1thermsensor> 
w1thermsensor> sensors = [{'id': '1', 'temperature': 20, 'type': <Sensor.DS18B20: 40>}]
w1thermsensor> 
w1thermsensor>     @pytest.mark.parametrize(
w1thermsensor>         "sensors",
w1thermsensor>         [
w1thermsensor>             # just a sensor
w1thermsensor>             ({"type": Sensor.DS18B20, "id": "1"},)
w1thermsensor>         ],
w1thermsensor>         indirect=["sensors"],
w1thermsensor>     )
w1thermsensor>     def test_repr_protocol(sensors):
w1thermsensor>         """Test the __repr__ protocol of a sensor instance"""
w1thermsensor>         # given
w1thermsensor>         sensor = W1ThermSensor()
w1thermsensor>         # when
w1thermsensor> >       sensor_copy = eval(repr(sensor))
w1thermsensor> 
w1thermsensor> tests/test_core.py:517: 
w1thermsensor> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
w1thermsensor> <string>:1: in <module>
w1thermsensor>     ???
w1thermsensor> /nix/store/44vp0f7j77ga3mkxwq3h3wvpd91qkn5i-python3.11-w1thermsensor-2.0.0/lib/python3.11/site-packages/w1thermsensor/core.py:150: in __init__
w1thermsensor>     self.BASE_DIRECTORY / (self.slave_prefix + self.id) / self.SLAVE_FILE
w1thermsensor> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
w1thermsensor> 
w1thermsensor> self = W1ThermSensor(sensor_type=40, sensor_id='1')
w1thermsensor> 
w1thermsensor>     @property
w1thermsensor>     def slave_prefix(self) -> str:
w1thermsensor>         """Returns the slave prefix for this temperature sensor"""
w1thermsensor> >       return "%s-" % hex(self.type.value)[2:]
w1thermsensor> E       AttributeError: 'int' object has no attribute 'value'
w1thermsensor> 
w1thermsensor> /nix/store/44vp0f7j77ga3mkxwq3h3wvpd91qkn5i-python3.11-w1thermsensor-2.0.0/lib/python3.11/site-packages/w1thermsensor/core.py:222: AttributeError
w1thermsensor> =========================== short test summary info ============================
w1thermsensor> FAILED tests/test_core.py::test_repr_protocol[sensors0] - AttributeError: 'int' object has no attribute 'value'
w1thermsensor> ======================== 1 failed, 144 passed in 1.05s =========================
```
Tests fail on python311. Best to report this upstream, if noone hasn't. We can disable the tests if it doesn't affect functionality, or disable the package on python311, if it does.
