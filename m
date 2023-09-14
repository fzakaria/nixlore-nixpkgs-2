From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata configDir creates files unreadable by netdata
Date: Thu, 14 Sep 2023 18:12:09 +0000
Message-ID: <255161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255161
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was attempting to add custom application groups [per the netdata documentation](https://learn.netdata.cloud/docs/data-collection/apm/application-monitoring#configuration).

The difference being that the nix module uses `/etc/netdata/conf.d` rather than `/etc/netdata/`.

I added this:

```nix
services.netdata.configDir = {
                     "apps_groups.conf" = pkgs.writeText "apps_groups.conf" ''
                     foobar *
                     '';
}
```

This should group all processes under group foobar.

However it didn't take affect and `journalctl -u netdata -f` revealed:

```
Sep 14 08:49:25 machine1 apps.plugin[279537]: PROCFILE: Cannot open file '/etc/netdata/conf.d/apps_groups.conf'
Sep 14 08:49:25 machine1 apps.plugin[279537]: Cannot read process groups configuration file '/etc/netdata/conf.d/apps_groups.conf'. Will try '/nix/store/2f146a1s26n67sp12p11gk3bcdamqfnd-netdata-1.42.2/lib/netdata/conf.d/apps_groups.conf'
```

I did notice that netdata runs as user `netdata` by default and permissions in the configuration directory are:


```
  /etc/netdata/conf.d:
  dr-xr-xr-x    2 root root       3 Dec 31  1969 .
  drwxrwxr-t 3885 root nixbld 22799 Sep 14 11:32 ..
  lrwxrwxrwx    1 root root      60 Dec 31  1969 apps_groups.conf -> /nix/store/bh1if22jk93kyhfqz1jj5g2rsl410m32-apps_groups.conf
```

So I tried setting `services.netdata.user = "root"` and `services.netdata.group = "root"`, but things still didn't work.

This leads me to believe there is something about [the capabilities for app.plugin in the netdata module](https://github.com/NixOS/nixpkgs/blob/639e7964231defbcef0b447d3f6062ff323e21d4/nixos/modules/services/monitoring/netdata.nix#L299) that could be causing this issue.

I'm not sure how to proceed further, so posting this issue.

### Steps To Reproduce
included above

### Expected behavior

Adding groups in the form above to work.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@raitobezarius @misizu @spacefrogg

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.15, NixOS, 23.11 (Tapir), 23.11.20230911.3a2786e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255161
