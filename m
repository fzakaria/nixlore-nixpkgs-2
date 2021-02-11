From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.2.2 -> 2021.2.3
Date: Thu, 11 Feb 2021 14:44:16 +0000
Message-ID: <112772.c777511685@nixpkgs.nixlore.dev>
In-Reply-To: <112772@nixpkgs.nixlore.dev>
References: <112772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112772#issuecomment-777511685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting...two runs of `nix-review pr 112772`:

- libvirt-based setup: https://github.com/NixOS/nixpkgs/pull/112772#issuecomment-777509684
- actual hardware: https://github.com/NixOS/nixpkgs/pull/112772#issuecomment-777511243

```bash 
[...]
builder for '/nix/store/1rxw6xfdcscvkx6n5xg9fsra401jiakq-homeassistant-2021.2.3.drv' failed with exit code 1; last 10 log lines:
      app[KEY_BANNED_IPS] = await async_load_ip_bans_config(
  
  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/wkw6fsjasr7jbbrlakxxpbiapa8hws42-python3-3.8.7/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR tests/components/system_log/test_init.py::test_normal_logs[pyloop] - Ru...
  ====== 3027 passed, 1 skipped, 11 warnings, 1 error in 136.04s (0:02:16) =======
```

Hmmm, and I thought that both machines are identical.
