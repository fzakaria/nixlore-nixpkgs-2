From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redis server hangs on activation
Date: Sun, 19 Mar 2023 11:40:24 +0000
Message-ID: <222005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222005
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Configured a Redis Server with TCP instead of Unix sockets

### Steps To Reproduce
```
services.redis = {
    servers.default = {
      enable = true;
      port = 6379;
      appendOnly = false;
      unixSocket = null;
      save = [ ];
      settings = {
        protected-mode = "no";
        maxmemory-policy = "volatile-random";
      };
    };
  };
```
```
systemctl status redis-default.service
● redis-default.service - Redis Server - redis-default
     Loaded: loaded (/etc/systemd/system/redis-default.service; enabled; preset: enabled)
     Active: activating (start) since Sun 2023-03-19 11:35:16 UTC; 36s ago
    Process: 11750 ExecStartPre=/nix/store/ba6x5zxmvb1ky2rgd2x8m9i5zy5j43ai-redis-default-prep-conf (code=exited, status=0/SUCCESS)
   Main PID: 11781 (redis-server)
         IP: 0B in, 0B out
         IO: 0B read, 4.0K written
      Tasks: 5 (limit: 2299)
     Memory: 2.8M
        CPU: 132ms
     CGroup: /system.slice/redis-default.service
             └─11781 "/nix/store/a3alik5hzic08sha03sq8ybf0hfjsi01-redis-7.0.9/bin/redis-server 127.0.0.1:6379"

Mar 19 11:35:16 nixos-base systemd[1]: Starting Redis Server - redis-default...
```
After like a minute it will be killed
```
Mar 19 11:36:46 nixos-base systemd[1]: redis-default.service: start operation timed out. Terminating.
Mar 19 11:36:46 nixos-base systemd[1]: redis-default.service: Failed with result 'timeout'.
Mar 19 11:36:46 nixos-base systemd[1]: Failed to start Redis Server - redis-default.
```
### Expected behavior
The redis server it works like with unix sockets

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Removing the unixSocket + port it works and does not hang

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05pre465036.194c2aa446b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222005
