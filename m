From: "jtara1" <jtara1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation.docker.rootless.daemon.settings is not working
Date: Sat, 30 Sep 2023 03:27:24 +0000
Message-ID: <258141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258141
X-GitHub-Login: jtara1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nixos option, `virtualisation.docker.rootless.daemon.settings`, is not equal to the `daemon.js` config file used with rootless `dockerd` and user systemd docker.service.

### Steps To Reproduce
Enable rootless docker and set some docker config settings
```nix
{ ... }: {
  virtualisation.docker.rootless = {
    enable = true;
    daemon.settings.debug = false;
  };
}
```
For other dockerd config options, see https://docs.docker.com/engine/reference/commandline/dockerd/#on-linux

Check contents of daemon.json loaded by rootless dockerd
```shell
srv=$(systemctl --user status docker)
echo "$srv"

cfg=$(echo "$srv" | grep '.*[0-9]+ dockerd --config-file=' | grep -o '/nix.*')
echo "$cfg"

cat "$cfg"
```
I get `{}` in the last line of stdout from the cmds. I expect it to be parsable as json with debug = false.

### Expected behavior
A clear and concise description of what you expected to happen.
I expected the user docker.service dockerd to load daemon.json config file that is equal to
```json
{ "debug": false }
```

### Additional context
Is this the testing of docker-rootless? https://github.com/NixOS/nixpkgs/blob/23.05/nixos/tests/docker-rootless.nix

Doesn't seem like some of the config of this issue is covered in the test.

I'm not familiar with the testing setup, but got this much to pass.

editing nixos/tests/docker-rootless.nix
```
      machine.succeed("${sudo} systemctl --user status docker > /tmp/docker-status")
```
```sh
  vim docker-rootless.nix 
  drv=$(nix-instantiate docker-rootless.nix)
  nix-store -r $drv
```

### Notify maintainers

@abbradar 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.05 (Stoat), 23.05.20230927.5cfafa1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(j): `""`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258141
