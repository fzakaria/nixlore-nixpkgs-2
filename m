From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python-unstable] home-assistant-cli: 0.9.3 -> 0.9.4
Date: Mon, 21 Jun 2021 12:22:16 +0000
Message-ID: <127634.c864989862@nixpkgs.nixlore.dev>
In-Reply-To: <127634@nixpkgs.nixlore.dev>
References: <127634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127634#issuecomment-864989862
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on master … so it is incompatible with older click versions now FWIW. This is mildly incompatible with the tesla component, which transitively depends on `typer` through `authcaptureproxy`. Typer isn't yet compatible with click 8.x.
```pytb
_____________________ test_commands_not_loads[completion] ______________________

plugin = 'completion'

    @pytest.mark.parametrize(
        "plugin",
        [
            'completion',
        ],
    )
    def test_commands_not_loads(plugin) -> None:
        """Test loading of command."""
        hac = HomeAssistantCli()
    
        ctx = cli.make_context('hass-cli', ['info'])
    
        cmd = hac.get_command(ctx, plugin)
    
>       assert not cmd
E       assert not <Group completion>

tests/test_plugins.py:85: AssertionError
=========================== short test summary info ============================
FAILED tests/test_plugins.py::test_commands_not_loads[completion] - assert no...
========================= 1 failed, 52 passed in 6.76s =========================
builder for '/nix/store/1idbbwx47azpbxdhswrsjxlya61krx76-homeassistant-cli-0.9.4.drv' failed with exit code 1
```
