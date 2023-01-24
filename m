From: "rdk31" <rdk31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: running ray as a systemd service
Date: Tue, 24 Jan 2023 16:20:41 +0000
Message-ID: <212451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212451
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to run ray (`python310Packages.ray`) using systemd and it crashes.

`cat /tmp/ray/session_latest/logs/*.err`
```console
Traceback (most recent call last):
  File "/nix/store/cwmwh5273nd1k7wkyxvzs925q9mmy8pj-python3.10-ray-2.0.0/lib/python3.10/site-packages/ray/autoscaler/_private/monitor.py", line 15, in <module>
    import ray
ModuleNotFoundError: No module named 'ray'
Traceback (most recent call last):
  File "/nix/store/cwmwh5273nd1k7wkyxvzs925q9mmy8pj-python3.10-ray-2.0.0/lib/python3.10/site-packages/ray/_private/workers/setup_worker.py", line 4, in <module>
    from ray._private.ray_constants import LOGGER_FORMAT, LOGGER_LEVEL
ModuleNotFoundError: No module named 'ray'
Traceback (most recent call last):
  File "/nix/store/cwmwh5273nd1k7wkyxvzs925q9mmy8pj-python3.10-ray-2.0.0/lib/python3.10/site-packages/ray/dashboard/agent.py", line 10, in <module>
    import ray
ModuleNotFoundError: No module named 'ray'
[2023-01-24 17:08:33,796 E 9976 10035] (raylet) agent_manager.cc:134: The raylet exited immediately because the Ray agent failed. The raylet fate shares with the agent. This can happen because the Ray agent was unexpectedly killed or failed. See `dashboard_agent.log` for the root cause.
```
Installing it globally by `python310.withPackages (p: with p; [ ray ])` and running `ray start --head --block` manually works.

### Steps To Reproduce
1. Add to system configuration
```nix
systemd.services.ray-agent = {
  description = "ray-agent";
  after = [ "network.target" ];
  wantedBy = [ "multi-user.target" ];
  serviceConfig = {
    RestartSec = 10;
    Restart = "on-failure";
    ExecStart = "${pkgs.python310Packages.ray}/bin/ray start --head --block";
  };
};
```
2. Apply the configuration

### Expected behavior

Ray successfully starts.

### Notify maintainers

@BillHuang2001

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212451
