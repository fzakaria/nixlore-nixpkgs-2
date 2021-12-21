From: "kstenerud" <kstenerud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXD cloud-init support is broken
Date: Tue, 21 Dec 2021 05:14:31 +0000
Message-ID: <151507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151507
X-GitHub-Login: kstenerud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cloud-init never completes when creating a container via LXD in NixOS. It seems to get stuck right at the beginning because no commands get executed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable lxd (virtualisation.lxd.enable = true) and add yourself to the lxd group
2. Run the following from a shell:
```
cat << EOF >config.yml
#cloud-config
runcmd:
  - touch /run/cloud-config-did-run
EOF

lxc launch ubuntu: x --config=user.user-data="$(cat config.yml)"
lxc exec x -- bash -c "cloud-init status --wait"
```
### Expected behavior
It launches a container, prints a few dots to the screen and exits, after which one can see a file `cloud-config-did-run` in `/run` inside the container (this is what happens if run on an Ubuntu host).

### Actual behavior
`cloud-init status --wait` never completes, even after 30 minutes. It just fills the entire screen with dots as it waits to complete, and the file never gets created in `/run`. In fact, no cloud-init directives get run at all (I'm just using `runcmd` as a quick example).

### Additional context
Comparing to Ubuntu's behaviour:

#### /var/log/cloud-init-output.log

Both start the same but on an Ubuntu host the container has the following at the end of the log whereas on a Nixos host it does not:
```
Cloud-init v. 21.4-0ubuntu1~20.04.1 running 'modules:config' at Tue, 21 Dec 2021 04:36:00 +0000. Up 16.37 seconds.
Cloud-init v. 21.4-0ubuntu1~20.04.1 running 'modules:final' at Tue, 21 Dec 2021 04:36:01 +0000. Up 17.41 seconds.
ci-info: no authorized SSH keys fingerprints found for user ubuntu.
Cloud-init v. 21.4-0ubuntu1~20.04.1 finished at Tue, 21 Dec 2021 04:36:01 +0000. Datasource DataSourceNoCloud [seed=/var/lib/cloud/seed/nocloud-net][dsmode=net].  Up 17.64 seconds
```
#### /var/log/cloud-init.log

On a Nixos host the log file ends here (on an Ubuntu host there are another 200 or so lines afterwards):
```
2021-12-21 04:41:25,312 - main.py[DEBUG]: Ran 15 modules with 0 failures
2021-12-21 04:41:25,313 - atomic_helper.py[DEBUG]: Atomically writing to file /var/lib/cloud/data/status.json (via temporary file /var/lib/cloud/data/tmprkhv1111) - w: [644] 568 bytes/chars
2021-12-21 04:41:25,313 - util.py[DEBUG]: Reading from /proc/uptime (quiet=False)
2021-12-21 04:41:25,314 - util.py[DEBUG]: Read 20 bytes from /proc/uptime
2021-12-21 04:41:25,314 - util.py[DEBUG]: cloud-init mode 'init' took 1.577 seconds (1.58)
2021-12-21 04:41:25,314 - handlers.py[DEBUG]: finish: init-network: SUCCESS: searching for network datasources
```
### Notify maintainers
@Mic92

### Metadata
```console
[karl@nas:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev
copying path '/nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151507
