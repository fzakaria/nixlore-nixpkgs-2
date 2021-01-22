From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild does not remove obsolete /etc/cups/client.conf
Date: Fri, 22 Jan 2021 12:15:29 +0000
Message-ID: <110471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110471
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When `services.printing.clientConf` is set, a rebuild is run, and the option is subsequently unset, subsequent rebuilds don't remove the symlink /etc/cups/client.conf.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.printing.clientConf` to something.
2. Run `nixos-rebuild switch`.
3. Remove `services.printing.clientConf`.
4. Run `nixos-rebuild switch`.
5. Observe that `/etc/cups/client.conf` is still symlinked to the generation from step 2's `/nix/store/[hash]-client.conf`.

**Expected behavior**
`/etc/cups/client.conf` should no longer point at the previous generation's `/nix/store/[hash]-client.conf`.

**Additional context**
I'm not sure if this is relevant, but I am using Nix Flakes, and am erasing my root subvolume on every boot, with `systemd.tmpfiles.rules` used to persist `/var/lib/cups`. The relevant file can be found [here](https://github.com/chuahou/conf.nix/blob/master/nixos/persist.nix).

**Notify maintainers**
(I'm not sure who to @, so I'm just pinging the last person to modify a line containing `client.conf` in `nixos/modules/services/printing/cupsd.nix`. I apologize if I've got it wrong!) @abbradar 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.88, NixOS, 20.09.20210113.808b5dd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-20.09.2555.41dddb12837, nixos-hardware"`
 - channels(sgepk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.printing
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110471
