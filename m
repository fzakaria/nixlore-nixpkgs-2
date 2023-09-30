From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/virtualisation: add hostname option to oci-containers.
Date: Sat, 30 Sep 2023 23:34:41 +0000
Message-ID: <258299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258299
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds the `hostname` option to the `virtualisation.oci-containers.<name>` set. This maps to the `--hostname` argument for podman and docker. While they can be set using `extraOptions` it's nicer to not. Being able to set the hostname also allows for dynamic container lookup using `dnsmasq` or `systemd-resolved` with the podman dns resolver.

##### Reviewed points

- [x] changes are backward compatible
  - `hostname` is optional.
- [ ] removed options are declared with `mkRemovedOptionModule`
- [ ] changes that are not backward compatible are documented in release notes
- [X] module tests succeed on ARCHITECTURE
- [X] options types are appropriate
- [X] options description is set
- [X] options example is provided
- [X] documentation affected by the changes is updated
  - option documentation added.

##### Possible improvements

##### Comments

Testing with the following set:
```nix
virtualisation.oci-containers.containers = {
    "hello-world" = {
      image = "docker.io/library/hello-world:latest";
      autoStart = true;
      hostname = "not-hello-world.podman";
    };
  };
```
```bash
$ sudo podman inspect hello-world | jq .[].Config.Hostname
"not-hello-world.podman"
```
```bash
$ cat /nix/store/qz4z7mnadd69p7qhi637sgng6mf75gzg-unit-script-podman-hello-world-start/bin/podman-hello-world-start
set -e
exec podman run \
  --rm \
  --name='hello-world' \
  --log-driver=journald \
  --hostname='not-hello-world.podman' \
  --cidfile=/run/podman-'hello-world'.ctr-id \
  --cgroups=no-conmon \
  --sdnotify=conmon \
  -d \
  --replace \
  docker.io/library/hello-world:latest
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258299
base-commit: a2e2e61bb1c681bb04cc2c934102107ea7930047
