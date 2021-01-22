From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Fri, 22 Jan 2021 16:46:21 +0000
Message-ID: <108602.c765543784@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-765543784
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I'm back to failing. Here is more output regarding the python tests:

```

▸ sudo nixos-rebuild -v --show-trace --flake ".#birne" switch
[sudo] password for pinpox:
warning: Git tree '/var/src/machine-config' is dirty
building the system configuration...
warning: Git tree '/var/src/machine-config' is dirty
building '/nix/store/ddifxrf1yhmm7q42pbajypppdlj5ajns-homeassistant-2021.1.3.drv'...
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/ddifxrf1yhmm7q42pbajypppdlj5ajns-homeassistant-2021.1.3.drv' failed with exit code 1; last 10 log lines:
      app[KEY_BANNED_IPS] = await async_load_ip_bans_config(

  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/yi9a1fafijn0nf5m8qkmnl955vi2mncm-python3-3.8.6/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(

  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR tests/components/ssdp/test_init.py::test_scan_match_st[pyloop] - Runtim...
  ====== 2501 passed, 1 skipped, 11 warnings, 1 error in 169.19s (0:02:49) =======
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/fkvq3xckqkhvb2c9p5rphb93a26ychdj-unit-home-assistant.service.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/ablfc6156hwnjj2k0i5qs9ifp3l3g269-system-units.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/2rhzvz6wkd47rf0p91vcs9nk4m8vfxsn-etc.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/xmq5n6yixdzr7yxji7fagsphqdjhlv72-nixos-system-birne-21.03.20210117.68398d2.drv' failed to build
```

I'll probably disable the tests, but this seems like something that should be fixed anyway?
