From: "mbey-mw" <mbey-mw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx proxy suddenly fails with 'No such file or directory' on large POST
Date: Thu, 28 Sep 2023 10:24:23 +0000
Message-ID: <257812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257812
X-GitHub-Login: mbey-mw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using nginx as a proxy with 'large' requests it stops working under certain conditions with error messages like

```log
Aug 30 16:37:38 master-d6fe9a19 nginx[630]: 2023/08/30 16:37:38 [crit] 630#630: *4513431 open() "/tmp/nginx_client_body/0000000009" failed (2: No such file or directory), client: 10.10.69.34, server: mdi-web, request: "PUT /api/rest/v1/blob/S6mLU5bKEGs?4k_hd_wallpapers_11.jpg HTTP/1.1", host: "10.10.69.92", referr>
```

Seems that systemd-tmpfiles.service is deleting the subdirectory in tmp preventing nginx from functioning properly. This happens after 10 days of inactivity.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Activate nginx.service
2. Wait 10 days leaving the service unused
3. Check existence of /tmp/systemd-private-%b-nginx.service-*/tmp/nginx_client_body

### Expected behavior
The directories in tmp created by nginx on startup are never deleted while nginx is running.

Our current workaround is

```nix
  # do not delete the directories created upon nginx startup
  systemd.tmpfiles.rules = [
    "X /tmp/systemd-private-%b-nginx.service-*/tmp/nginx_*"
  ];
```

This rule should be included automatically when nginx is enabled.

### Additional context
Seems to exist since #198314 (544c526393f15c946a77ed0f6f11f5d3b90e50b8). 

### Notify maintainers

@fpletz @ajs124 @raitobezarius

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@master-2337c24c:~]# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, MDI master, 96dd4bff, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257812
