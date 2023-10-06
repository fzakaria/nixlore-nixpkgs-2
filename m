From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx file uploads now stored in /tmp/nginx_client_body, which gets removed by systemd-tmpfiles after 10 days
Date: Fri, 06 Oct 2023 23:07:01 +0000
Message-ID: <259475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259475
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In 544c526393f15c946a77ed0f6f11f5d3b90e50b8 @Izorkin changed the default of client_body_temp_path from `/var/cache/nginx/client_body` to `/tmp/nginx_client_body`. This folder is automatically created, but since it's in tmp, it gets removed by systemd-tmpfiles if unused for 10 days, which can surprisingly break servers.

After it's broken by systemd-tmpfiles, any file uploads give an instant 500 error and you'll see  something like this in the system log:

```
2023/10/06 13:58:42 [crit] 993#993: *37276 open() "/tmp/nginx_client_body/0000000018" failed (2: No such file or directory), client: 127.0.0.1, server: localhost, request: "POST / HTTP/1.1", host: "localhost"
```

See my comment below for step-by-step details on how to reproduce.

A workaround is to set this in the conf file:

```
client_body_temp_path /var/cache/nginx/client_body;
```

### Notify maintainers
@fpletz @ajs124 @RaitoBezarius 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259475
