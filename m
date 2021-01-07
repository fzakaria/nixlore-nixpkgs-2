From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Taskserver not available after reboot
Date: Thu, 07 Jan 2021 11:58:54 +0000
Message-ID: <108662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108662
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Clients cannot connect to taskserver after a system update and reboot.

**To Reproduce**

1. Enable taskserver in configuration.nix
2. Enable autoUpgrade and autoUpgrade.allowReboot in configuration.nix
3. Wait for system upgrade and reboot
4. Taskserver clients respond with  `Could not connect to the Taskserver.`
5. Taskserver will become available after `nixos-rebuild switch` or `systemctl restart taskserver.service`

**Expected behavior**

Taskserver should be available after reboot without manual intervention.

**Additional context**

journalctl -u taskserver.service
```
Jan 07 04:43:45 univac systemd[1]: Stopping Taskwarrior Server...
Jan 07 04:43:45 univac systemd[1]: taskserver.service: Succeeded.
Jan 07 04:43:45 univac systemd[1]: Stopped Taskwarrior Server.
-- Reboot --
Jan 07 04:47:50 univac systemd[1]: Starting Taskwarrior Server...
Jan 07 04:47:58 univac systemd[1]: Started Taskwarrior Server.
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 ==== taskd 1.1.0  ====
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Serving from /var/lib/taskserver
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Using address task.pdp8.info
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Using port 53589
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Using family
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Queue size 10 requests
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Request size limit 10485760 bytes
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 IP logging off
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 CA          /var/lib/taskserver/keys/ca.cert
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Certificate /var/lib/taskserver/keys/server.cert
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Private Key /var/lib/taskserver/keys/server.key
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 CRL         /var/lib/taskserver/keys/server.crl
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Server starting
Jan 07 04:48:02 univac taskd[2051]: 2021-01-07 03:48:02 Name or service not known
Jan 07 04:48:02 univac systemd[1]: taskserver.service: Succeeded.
```
/etc/nixos/configuration.nix
```
...

   taskserver = {
      enable = true;
      listenHost = "task.pdp8.info";
      fqdn = "task.pdp8.info";
      organisations.pdp8.users = ["ch"];
      requestLimit = 10485760;
    };

...

  system = {
    stateVersion = "20.03"; # Did you read the comment?
    autoUpgrade.enable = true;
    autoUpgrade.allowReboot = true;
  };

...
```
Task client:
```
~> task sync
Syncing with task.pdp8.info:53589

Could not connect to task.pdp8.info 53589
Sync failed.  Could not connect to the Taskserver.
```
**Notify maintainers**

@matthiasbeyer, @makefu

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 20.09.2424.0a954ac5abe (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(tmp): `"nixpkgs-20.03.2882.51d115ac89d"`
 - channels(root): `"nixos-20.09.2517.d04a7a30979, home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108662
