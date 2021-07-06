From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant won't start
Date: Tue, 06 Jul 2021 10:58:11 +0000
Message-ID: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On master, home-assistant can't start on a fresh install

**To Reproduce**

config is
```nix
{
  services.home-assistant.enable = true;
}
```
journal is
```
Jul 06 12:49:58 home-nixos systemd[1]: Started Home Assistant.
Jul 06 12:50:02 home-nixos hass[26317]: 2021-07-06 12:50:02 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
Jul 06 12:50:03 home-nixos hass[26317]: 2021-07-06 12:50:03 ERROR (MainThread) [homeassistant.setup] Setup failed for recorder: Unable to import component: No module named 'sqlalchemy'
Jul 06 12:50:03 home-nixos hass[26317]: 2021-07-06 12:50:03 ERROR (MainThread) [homeassistant.setup] Error during setup of component http
Jul 06 12:50:03 home-nixos hass[26317]: Traceback (most recent call last):
Jul 06 12:50:03 home-nixos hass[26317]:   File "/nix/store/7adqcf54llbbv2ic04b7ylfncmbrvlgj-homeassistant-2021.6.6/lib/python3.8/site-packages/homeassistant/setup.py", line 248, in _async_setup_component
Jul 06 12:50:03 home-nixos hass[26317]:     result = await task
Jul 06 12:50:03 home-nixos hass[26317]:   File "/nix/store/7adqcf54llbbv2ic04b7ylfncmbrvlgj-homeassistant-2021.6.6/lib/python3.8/site-packages/homeassistant/components/http/__init__.py", line 162, in async_setup
Jul 06 12:50:03 home-nixos hass[26317]:     server = HomeAssistantHTTP(
Jul 06 12:50:03 home-nixos hass[26317]:   File "/nix/store/7adqcf54llbbv2ic04b7ylfncmbrvlgj-homeassistant-2021.6.6/lib/python3.8/site-packages/homeassistant/components/http/__init__.py", line 244, in __init__
Jul 06 12:50:03 home-nixos hass[26317]:     setup_cors(app, cors_origins)
Jul 06 12:50:03 home-nixos hass[26317]:   File "/nix/store/7adqcf54llbbv2ic04b7ylfncmbrvlgj-homeassistant-2021.6.6/lib/python3.8/site-packages/homeassistant/components/http/cors.py", line 35, in setup_cors
Jul 06 12:50:03 home-nixos hass[26317]:     import aiohttp_cors
Jul 06 12:50:03 home-nixos hass[26317]: ModuleNotFoundError: No module named 'aiohttp_cors'
Jul 06 12:50:03 home-nixos hass[26317]: 2021-07-06 12:50:03 ERROR (MainThread) [homeassistant.setup] Unable to set up dependencies of system_log. Setup failed for dependencies: http
Jul 06 12:50:03 home-nixos hass[26317]: 2021-07-06 12:50:03 ERROR (MainThread) [homeassistant.setup] Setup failed for system_log: Could not set up all dependencies.
[... etc]
```
**Additional context**
I cleared /var/lib/hass to be sure

**Notify maintainers**

@fabaff

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.5, NixOS, 21.11pre300283.f930ea227ce (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(wmertens): `"home-manager, nixpkgs-20.09pre235456.127634e4af8"`
 - channels(root): `"nixos-21.11pre300226.20887e4bbfd, nixos-hardware, nixpkgs-21.11pre300283.f930ea227ce"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: home-assistant
# a list of nixos modules affected by the problem
module: home-assistant
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129425
