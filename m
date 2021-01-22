From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Fri, 22 Jan 2021 15:59:14 +0000
Message-ID: <108602.c765507361@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-765507361
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt sorry, I accidentaly deleted my comment. `home-manager` is failing to build because of some tests still:
```
▸ nix-build ./krops.nix -A birne && ./result
/nix/store/1qaii67qh7r8hdkdmqgw2y762bx8f55b-deploy-birne
+ /nix/store/grm0kmhcm8zld7i6l2lfiw6c1s504qjp-populate.192.168.2.84.machine-config
sending incremental file list
./
tags
.git/FETCH_HEAD
.git/objects/
modules/home-assistant/
modules/home-assistant/default.nix

sent 65,352 bytes  received 431 bytes  131,566.00 bytes/sec
total size is 9,751,245  speedup is 148.23
+ /nix/store/a0zv3w9sjilgf73icpnfv4d8fwkn76i8-populate.192.168.2.84.secrets
sending incremental file list
./
borg-server/
borg/
cloudflare/
monit/
ssh/
ssh/root/
wireguard/

sent 468 bytes  received 47 bytes  343.33 bytes/sec
total size is 1,212  speedup is 2.35
warning: Git tree '/var/src/machine-config' is dirty
building the system configuration...
warning: Git tree '/var/src/machine-config' is dirty
building '/nix/store/dabjnd0hc56zc8aas8305bcsq7zl50m9-homeassistant-2021.1.3.drv'...
building '/nix/store/54g8lfs08z8nb1946jg22xm60m5jrdm6-configuration.json.drv'...
building '/nix/store/skyfjw629ydnc17qy105w08axwm26qfn-configuration.yaml.drv'...
building '/nix/store/zmd7ln1avpm0sj048zkgipjivfacnlaw-unit-script-home-assistant-pre-start.drv'...
error: --- Error --- nix
builder for '/nix/store/dabjnd0hc56zc8aas8305bcsq7zl50m9-homeassistant-2021.1.3.drv' failed with exit code 1; last 10 log lines:
      app[KEY_BANNED_IPS] = await async_load_ip_bans_config(

  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/yi9a1fafijn0nf5m8qkmnl955vi2mncm-python3-3.8.6/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(

  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR tests/components/ssdp/test_init.py::test_scan_match_st[pyloop] - Runtim...
  ====== 2501 passed, 1 skipped, 11 warnings, 1 error in 169.07s (0:02:49) =======
error: --- Error --- nix
1 dependencies of derivation '/nix/store/7mbz7wqckfa19ls5milsmdfmxxj7ff07-unit-home-assistant.service.drv' failed to build
error: --- Error --- nix
1 dependencies of derivation '/nix/store/0ivfl11fc93vnz4bka2alif5n53pwfnb-system-units.drv' failed to build
error: --- Error --- nix
1 dependencies of derivation '/nix/store/gnc9yspvc6crf8n7f9irdgbqcdcxv4m6-etc.drv' failed to build
error: --- Error --- nix
1 dependencies of derivation '/nix/store/0ss54wzr3m8ycmh0sl3bxsbibjanx3fd-nixos-system-birne-21.03.20210117.68398d2.drv' failed to build
warning: Git tree '/var/src/machine-config' is dirty
building the system configuration...
warning: Git tree '/var/src/machine-config' is dirty
building '/nix/store/dabjnd0hc56zc8aas8305bcsq7zl50m9-homeassistant-2021.1.3.drv'...
error: --- Error --- nix
builder for '/nix/store/dabjnd0hc56zc8aas8305bcsq7zl50m9-homeassistant-2021.1.3.drv' failed with exit code 1; last 10 log lines:
      app[KEY_BANNED_IPS] = await async_load_ip_bans_config(

  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/yi9a1fafijn0nf5m8qkmnl955vi2mncm-python3-3.8.6/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(

  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR tests/components/ssdp/test_init.py::test_scan_match_st[pyloop] - Runtim...
  ====== 2501 passed, 1 skipped, 11 warnings, 1 error in 168.88s (0:02:48) =======
error: --- Error --- nix
1 dependencies of derivation '/nix/store/7mbz7wqckfa19ls5milsmdfmxxj7ff07-unit-home-assistant.service.drv' failed to build
error: --- Error --- nix
1 dependencies of derivation '/nix/store/0ivfl11fc93vnz4bka2alif5n53pwfnb-system-units.drv' failed to build
error: --- Error --- nix
1 dependencies of derivation '/nix/store/gnc9yspvc6crf8n7f9irdgbqcdcxv4m6-etc.drv' failed to build
error: --- Error --- nix
1 dependencies of derivation '/nix/store/0ss54wzr3m8ycmh0sl3bxsbibjanx3fd-nixos-system-birne-21.03.20210117.68398d2.drv' failed to build
```

I'm tryin to use it with this minimal config: https://gist.github.com/pinpox/9a6b5bd1d0f7cee3827f1106e35eeebd
